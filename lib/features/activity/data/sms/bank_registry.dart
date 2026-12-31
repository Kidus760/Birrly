import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'bank_pack.dart';

String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

int _cmp(List<int> x, List<int> y) {
  for (var i = 0; i < x.length; i++) {
    if (x[i] != y[i]) return x[i].compareTo(y[i]);
  }
  return 0;
}

final RegExp _anyAmtRe = RegExp(
  r'(?:\b(?:ETB|Birr|Br)\s*-?\d[\d,]*(?:\.\d+)?|\d[\d,]*(?:\.\d+)?\s*(?:ETB\b|Birr\b|Br\b|ብር))',
  caseSensitive: false,
);

final BankPack genericBankPack = BankPack.fromJson({
  'id': 'other_bank',
  'name': 'Other Bank',
  'kind': 'bank',
  'color': '#4A6FA5',
  'priority': -100,
  'digits': 4,
  'senders': <String>[],
  'keywords': <String>[],
  'ref': [
    r'(?:transaction\s+number\s+is|Txn\s*ID:|Ref(?:erence)?(?:\s*No\.?)?:?)\s*(?<v>[A-Za-z0-9_-]+)',
    r'(?:receipt|slip)[^?\s]*[?&]trx=(?<v>[A-Za-z0-9_-]+)',
    r'(?:receipt|mbreciept)[^/\s]*/(?<v>[A-Za-z0-9_-]+)',
  ],
  'rules': <Map<String, dynamic>>[],
  'fallback': {'enabled': true},
});

class BankRegistry {
  BankRegistry(this.packs, {required String ignorePattern})
      : ignore = RegExp(ignorePattern, caseSensitive: false);

  final List<BankPack> packs;
  final RegExp ignore;

  /// The bank this message belongs to, or null when it is not a bank message.
  BankPack? resolve(String? sender, String body) {
    if (ignore.hasMatch(body)) return null;
    final bySender = _bySender(sender);
    if (bySender != null) return bySender;
    final byPriority = [...packs]..sort((a, b) => b.priority.compareTo(a.priority));
    for (final p in byPriority) {
      if (p.keywordHit(body)) return p;
    }
    if (_looksLikeGenericBankTx(body)) return genericBankPack;
    return null;
  }

  bool _looksLikeGenericBankTx(String body) {
    final balMatch = genericBankPack.balanceRe.firstMatch(body);
    if (balMatch == null) return false;
    final hasTxAmt = _anyAmtRe
        .allMatches(body)
        .any((m) => m.start < balMatch.start || m.end > balMatch.end);
    if (!hasTxAmt) return false;
    return genericBankPack.fallback.incoming.hasMatch(body) ||
        genericBankPack.fallback.outgoing.hasMatch(body);
  }

  bool isRelevant(String? sender, String body) => resolve(sender, body) != null;

  /// Changes when a pack or the ignore pattern changes: skipped messages are then read again (A12).
  String get signature {
    final text = [for (final p in packs) jsonEncode(p.json), ignore.pattern].join('\n');
    return sha256.convert(utf8.encode(text)).toString();
  }

  BankPack? _bySender(String? address) {
    final a = _norm(address ?? '');
    if (a.isEmpty) return null;
    BankPack? best;
    List<int>? bestKey;
    for (final p in packs) {
      for (final s in p.senders) {
        final c = _norm(s);
        if (c.isEmpty) continue;
        final exact = a == c;
        if (!exact && !(c.length >= 5 && a.contains(c))) continue; // short codes: exact only
        final key = [exact ? 1 : 0, c.length, a.indexOf(c) == 0 ? 1 : 0, -(a.length - c.length)];
        if (bestKey == null || _cmp(key, bestKey) > 0) {
          best = p;
          bestKey = key;
        }
      }
    }
    return best;
  }
}
