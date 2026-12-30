import 'text_utils.dart';

RegExp compilePattern(String src) => RegExp(
      src.replaceAllMapped(RegExp(r'\{(AMT|DT):(\w+)\}'), (m) {
        final name = m[2]!;
        return m[1] == 'AMT'
            ? r'(?:\b(?:ETB|Birr|Br)\s*-?(?<' +
                name +
                r'>\d[\d,]*(?:\.\d+)?)|(?<' +
                name +
                r'_suf>\d[\d,]*(?:\.\d+)?)\s*(?:ETB\b|Birr\b|Br\b|ብር))'
            : r'(?<' +
                name +
                r'>(?:\d{2}[/-]\d{2}[/-]\d{4}|\d{4}[/-]\d{2}[/-]\d{2})(?:\s+\d{2}:\d{2}:\d{2})?)';
      }),
      caseSensitive: false,
      multiLine: true,
      dotAll: true,
    );

class ParseRule {
  ParseRule.fromJson(Map<String, dynamic> j)
      : id = j['id'] as String,
        re = compilePattern(j['regex'] as String),
        type = j['type'] as String,
        category = j['category'] as String,
        description = (j['description'] as String?) ?? '',
        extras = [
          for (final e in (j['extras'] as List? ?? const []))
            MapEntry(e['name'] as String, compilePattern(e['regex'] as String)),
        ],
        fee = j['fee'] as Map<String, dynamic>?,
        dateFromText = (j['dateFromText'] as bool?) ?? true,
        ciGroup = (j['categoryIf'] as Map?)?['group'] as String?,
        ciRe = (j['categoryIf'] as Map?) == null
            ? null
            : RegExp(j['categoryIf']['matches'] as String, caseSensitive: false),
        ciCat = (j['categoryIf'] as Map?)?['category'] as String?;

  final String id, type, category, description;
  final RegExp re;
  final List<MapEntry<String, RegExp>> extras;
  final Map<String, dynamic>? fee;
  final bool dateFromText;
  final String? ciGroup, ciCat;
  final RegExp? ciRe;
}

class Fallback {
  Fallback.fromJson(Map<String, dynamic>? j)
      : enabled = (j?['enabled'] as bool?) ?? true,
        incoming = RegExp(
            (j?['incoming'] as String?) ??
                r'received|credited|deposit|cash[- ]in|refund|incoming|ተቀብለዋል|ተላልፏል|ገቢ',
            caseSensitive: false),
        outgoing = RegExp(
            (j?['outgoing'] as String?) ??
                r'paid|debited|transferred|sent|withdr|purchase|bought|outgoing|ልከዋል|ከፍለዋል|አስተላልፈዋል|ወጪ',
            caseSensitive: false),
        strongOutgoing = RegExp(
            (j?['strongOutgoing'] as String?) ??
                r'debited|paid|withdr|bought|ከፍለዋል|ልከዋል|አስተላልፈዋል',
            caseSensitive: false);
  final bool enabled;
  final RegExp incoming, outgoing, strongOutgoing;
}

class BankPack {
  BankPack.fromJson(this.json)
      : id = json['id'] as String,
        name = json['name'] as String,
        kind = (json['kind'] as String?) ?? 'bank',
        color = (json['color'] as String?) ?? '#4A6FA5',
        priority = (json['priority'] as int?) ?? 0,
        senders = List<String>.from(json['senders'] ?? const []),
        keywords = List<String>.from(json['keywords'] ?? const []),
        digits = (json['digits'] as int?) ?? 4,
        balanceRe = compilePattern((json['balance'] as String?) ??
            r'(?:\bbal(?:ance)?(?:\s+(?:now\s+is|is\s+now|is|now|of|:))*|ቀሪ\s+ሂሳብ(?:\s*(?:is|:))?)\s*(?::\s*)?{AMT:v}'),
        refRes = [for (final s in (json['ref'] as List? ?? const [])) compilePattern(s as String)],
        fallback = Fallback.fromJson(json['fallback'] as Map<String, dynamic>?),
        rules = [for (final r in (json['rules'] as List? ?? const [])) ParseRule.fromJson(r as Map<String, dynamic>)];

  final Map<String, dynamic> json;
  final String id, name, kind, color;
  final int priority, digits;
  final List<String> senders, keywords;
  final RegExp balanceRe;
  final List<RegExp> refRes;
  final Fallback fallback;
  final List<ParseRule> rules;

  /// bank: "`id`_`last N`", wallet: "`id`", unknown account on a bank: "`id`_?"
  String accountId(String? rawAccount) {
    if (digits == 0) return id;
    if (rawAccount == null) return '${id}_?';
    return '${id}_${lastDigits(rawAccount, digits)}';
  }

  bool keywordHit(String body) {
    final b = body.toLowerCase();
    return keywords.any((k) => k.split('+').every((p) => b.contains(p.trim().toLowerCase())));
  }

  double? balanceOf(String b) {
    final m = balanceRe.firstMatch(b);
    return parseNum(grp(m, 'v') ?? grp(m, 'v_suf'));
  }

  String? refOf(String b) {
    for (final re in refRes) {
      final m = re.firstMatch(b);
      final v = grp(m, 'v') ?? grp(m, 'v_suf');
      if (v != null) return v;
    }
    return null;
  }
}
