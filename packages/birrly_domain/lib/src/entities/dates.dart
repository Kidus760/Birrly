const List<String> kMonths = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
];

String _pad2(int n) => n < 10 ? '0$n' : '$n';

/// Monday 00:00:00 local time
DateTime startOfWeek(DateTime d) {
  final x = DateTime(d.year, d.month, d.day);
  return x.subtract(Duration(days: (x.weekday - 1) % 7));
}

/// 1st of month 00:00:00 local time
DateTime startOfMonth(DateTime d) => DateTime(d.year, d.month, 1);

DateTime addDays(DateTime d, int n) => d.add(Duration(days: n));

DateTime addMonths(DateTime d, int n) {
  final year = d.year + ((d.month - 1 + n) ~/ 12);
  final month = ((d.month - 1 + n) % 12) + 1;
  return DateTime(year, month, 1);
}

String monthKey(DateTime d) => '${d.year}-${_pad2(d.month)}';

String isoWeekKey(DateTime d) {
  // ISO week number calculation
  final t = DateTime.utc(d.year, d.month, d.day);
  final dayNr = (t.weekday); // 1 = Monday, 7 = Sunday
  final thurs = t.add(Duration(days: 4 - dayNr));
  final y0 = DateTime.utc(thurs.year, 1, 1);
  final week = ((thurs.difference(y0).inDays + 1) / 7).ceil();
  return '${thurs.year}-W${_pad2(week)}';
}

String periodKey(String period, DateTime d) =>
    period == 'monthly' ? monthKey(d) : isoWeekKey(d);

String monthLabel(DateTime d) => kMonths[d.month - 1];

String dayMonth(DateTime d) => '${d.day} ${kMonths[d.month - 1]}';

String fmtDate(String iso) {
  final d = DateTime.parse(iso).toLocal();
  return '${d.day} ${kMonths[d.month - 1]} ${d.year}';
}

String fmtTime(String iso) {
  final d = DateTime.parse(iso).toLocal();
  return '${_pad2(d.hour)}:${_pad2(d.minute)}';
}

String fmt(double n, [int decimals = 2]) {
  final sign = n < 0 ? '-' : '';
  final absN = n.abs();
  final fixed = absN.toStringAsFixed(decimals);
  final parts = fixed.split('.');
  final intPart = parts[0];
  final decPart = parts.length > 1 ? parts[1] : '';

  final buffer = StringBuffer();
  final len = intPart.length;
  for (var i = 0; i < len; i++) {
    if (i > 0 && (len - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(intPart[i]);
  }

  return sign + buffer.toString() + (decPart.isNotEmpty ? '.$decPart' : '');
}
