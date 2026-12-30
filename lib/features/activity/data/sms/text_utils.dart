import 'dart:math' as math;

double r2(double x) => (x * 100).round() / 100; // same as JS +x.toFixed(2)

double? parseNum(String? s) =>
    s == null ? null : double.tryParse(s.replaceAll(',', ''));

/// Last [n] digits of an account text like "1********1111" -> "1111".
String lastDigits(String s, int n) {
  final d = s.replaceAll(RegExp(r'[^0-9]'), '');
  return d.length <= n ? d : d.substring(d.length - n);
}

/// Dart THROWS if you ask for a group name that is not in the regex. Always use this.
String? grp(RegExpMatch? m, String name) =>
    (m != null && m.groupNames.contains(name)) ? m.namedGroup(name) : null;

/// Trim and drop a trailing "." or "," that the regex dragged along.
String? cleanText(String? s) {
  if (s == null) return null;
  final t = s.trim().replaceAll(RegExp(r'[.,]+$'), '').trim();
  return t.isEmpty ? null : t;
}

double nonNegative(double x) => math.max(0.0, x);
