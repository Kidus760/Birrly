import 'bank_pack.dart';
import 'bank_registry.dart';
import 'text_utils.dart';

class ParsedSms {
  const ParsedSms({
    required this.accountId,
    required this.type,
    required this.amount,
    required this.fee,
    required this.description,
    required this.category,
    required this.date,
    required this.balanceAfter,
    this.counterparty,
    this.txRef,
  });

  final String accountId, type, description, category, date; // date = ISO-8601 UTC
  final double amount, fee, balanceAfter;
  final String? counterparty, txRef;
}

final _dtDmy = RegExp(r'(\d{2})[/-](\d{2})[/-](\d{4})\s+(\d{2}):(\d{2}):(\d{2})');
final _dtYmd = RegExp(r'(\d{4})[/-](\d{2})[/-](\d{2})\s+(\d{2}):(\d{2}):(\d{2})');
final _amt = RegExp(
  r'(?:\b(?:ETB|Birr|Br)\s*-?(\d[\d,]*(?:\.\d+)?)|(\d[\d,]*(?:\.\d+)?)\s*(?:ETB\b|Birr\b|Br\b|ብር))',
  caseSensitive: false,
);

/// Parses "dd/mm/yyyy hh:mm:ss", "dd-mm-yyyy hh:mm:ss", or "yyyy-mm-dd hh:mm:ss";
/// falls back to the phone's SMS timestamp when no full date-time is present.
String _date(String? s, int smsMs) {
  if (s != null) {
    final m1 = _dtDmy.firstMatch(s);
    if (m1 != null) {
      return DateTime(
        int.parse(m1[3]!),
        int.parse(m1[2]!),
        int.parse(m1[1]!),
        int.parse(m1[4]!),
        int.parse(m1[5]!),
        int.parse(m1[6]!),
      ).toUtc().toIso8601String();
    }
    final m2 = _dtYmd.firstMatch(s);
    if (m2 != null) {
      return DateTime(
        int.parse(m2[1]!),
        int.parse(m2[2]!),
        int.parse(m2[3]!),
        int.parse(m2[4]!),
        int.parse(m2[5]!),
        int.parse(m2[6]!),
      ).toUtc().toIso8601String();
    }
  }
  return DateTime.fromMillisecondsSinceEpoch(smsMs).toUtc().toIso8601String();
}

String _render(String t, Map<String, String?> v) =>
    t.replaceAllMapped(RegExp(r'\{(\w+)(?::last(\d))?(?:\|([^}]*))?\}'), (m) {
      var s = v[m[1]];
      if (s == null || s.isEmpty) return m[3] ?? '';
      if (m[2] != null) s = lastDigits(s, int.parse(m[2]!));
      return s;
    });

class _AccountPick {
  const _AccountPick(this.account, {this.ambiguous = false});
  final String? account;
  final bool ambiguous;
}

const String _acctToken = r'(?=[0-9*xX]*\d)[\d*xX]{3,}';

_AccountPick _pickAccountWithStatus(String b, bool incoming) {
  List<String> all(String re) =>
      RegExp(re, caseSensitive: false).allMatches(b).map((m) => m[1]!).toList();
  final yours = all('your\\s+account\\s*(?:no\\.?|number|#)?\\s*:?\\s*($_acctToken)');
  if (yours.isNotEmpty) return _AccountPick(incoming ? yours.last : yours.first);
  final has = all('account\\s+(?:no\\.?|number|#)?\\s*:?\\s*($_acctToken)\\s+(?:has\\s+been|was|is)');
  if (has.isNotEmpty) return _AccountPick(has.first);
  final cue = all(incoming ? 'to\\s+account\\s*(?:no\\.?|number|#)?\\s*:?\\s*($_acctToken)' : 'from\\s+account\\s*(?:no\\.?|number|#)?\\s*:?\\s*($_acctToken)');
  if (cue.isNotEmpty) return _AccountPick(cue.first);
  final any = all('(?:account|a/c)\\s*(?:no\\.?|number|#)?\\s*:?\\s*($_acctToken)');
  if (any.isEmpty) return const _AccountPick(null);
  if (any.toSet().length == 1) return _AccountPick(any.first);
  return const _AccountPick(null, ambiguous: true);
}

/// Only the generic fallback has to guess which account number is the user's.
String? pickAccount(String b, bool incoming) => _pickAccountWithStatus(b, incoming).account;

class PackEngine {
  PackEngine(this.registry);
  final BankRegistry registry;

  ParsedSms? parse(String raw, int smsMs, String? sender) {
    final b = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    final pack = registry.resolve(sender, b);
    if (pack == null) return null;
    final packBalance = pack.balanceOf(b);

    for (final r in pack.rules) {
      final m = r.re.firstMatch(b);
      if (m == null) continue;
      final v = <String, String?>{};
      for (final n in m.groupNames) {
        final val = cleanText(m.namedGroup(n));
        if (n.endsWith('_suf')) {
          final base = n.substring(0, n.length - 4);
          v[base] ??= val;
        } else {
          v[n] ??= val;
        }
      }
      for (final e in r.extras) {
        final em = e.value.firstMatch(b);
        v[e.key] = cleanText(grp(em, 'v') ?? grp(em, 'v_suf'));
      }
      final amount = parseNum(v['amount']);
      final balance = parseNum(v['balance']) ?? packBalance;
      if (amount == null || balance == null) continue; // a balance is mandatory
      var category = r.category;
      if (r.ciGroup != null && r.ciRe != null && r.ciRe!.hasMatch(v[r.ciGroup] ?? '')) {
        category = r.ciCat ?? category;
      }
      return ParsedSms(
        accountId: pack.accountId(v['account']),
        type: r.type,
        amount: amount,
        fee: _fee(r.fee, v, amount),
        counterparty: v['counterparty'] ?? v['receiver'] ?? v['creditor'] ?? v['sender'] ?? v['source'],
        description: _render(r.description, v),
        category: category,
        date: r.dateFromText ? _date(v['date'] ?? b, smsMs) : _date(null, smsMs),
        balanceAfter: balance,
        txRef: v['reference'] ?? pack.refOf(b),
      );
    }
    return _fallback(pack, b, smsMs, packBalance);
  }

  double _fee(Map<String, dynamic>? f, Map<String, String?> v, double amount) {
    if (f != null && f['sum'] is List) {
      return r2((f['sum'] as List).fold<double>(0, (a, n) => a + (parseNum(v[n as String]) ?? 0)));
    }
    final totalKey = f?['totalMinusAmount'] as String? ?? 'totalAmount';
    final total = parseNum(v[totalKey]);
    if (total != null) return nonNegative(r2(total - amount));
    if (f != null) return 0;
    return r2(['serviceCharge', 'vat', 'disasterFund', 'disasterRecovery']
        .fold<double>(0, (a, n) => a + (parseNum(v[n]) ?? 0)));
  }

  ParsedSms? _fallback(BankPack p, String b, int smsMs, double? balance) {
    if (!p.fallback.enabled || balance == null) return null;
    final balMatch = p.balanceRe.firstMatch(b);
    RegExpMatch? am;
    for (final m in _amt.allMatches(b)) {
      if (balMatch != null && m.start >= balMatch.start && m.end <= balMatch.end) {
        continue;
      }
      am = m;
      break;
    }
    if (am == null) return null;
    final amtNum = parseNum(am[1] ?? am[2]);
    if (amtNum == null) return null;
    final inc = p.fallback.incoming.hasMatch(b);
    final out = p.fallback.outgoing.hasMatch(b);
    if (!inc && !out) return null;
    final incoming = inc && !(out && p.fallback.strongOutgoing.hasMatch(b));
    String? raw;
    if (p.digits > 0) {
      final pick = _pickAccountWithStatus(b, incoming);
      if (pick.ambiguous) return null; // ambiguous -> skip the message, never guess
      raw = pick.account;
    }
    final who = RegExp(
            r"(?:from|to|by)\s+(?!your\b|account\b|a/c\b|other\s+bank\b)([A-Za-z][A-Za-z .'-]{2,40}?)\s*(?:\(|on\b|\bat\b|\bin\b|\.|,|with\b|\d|$)",
            caseSensitive: false)
        .firstMatch(b)?[1]
        ?.trim();
    return ParsedSms(
      accountId: p.accountId(raw),
      type: incoming ? 'income' : 'expense',
      amount: amtNum,
      fee: 0,
      counterparty: who,
      description: who != null ? '${incoming ? 'Received from' : 'Paid to'} $who' : (incoming ? 'Money received' : 'Payment'),
      category: incoming ? 'income' : 'other',
      date: _date(b, smsMs),
      balanceAfter: balance,
      txRef: p.refOf(b),
    );
  }
}
