/// Ethiopian calendar (Bahire Hasab) conversion and formatting helpers.
///
/// Uses the standard Julian Day Number (JDN) algorithm for exact conversion
/// between the Gregorian calendar and the 13-month Ethiopian calendar
/// (12 months of 30 days + Pagume of 5 days, or 6 days when `year % 4 == 3`).
class EtDate {
  const EtDate(this.year, this.month, this.day);

  final int year;
  final int month; // 1..13
  final int day; // 1..30 (or 1..5/6 for month 13)

  /// JDN offset for the Ethiopic epoch (Meskerem 1, 1 EC = JDN 1724221).
  static const int _ethiopicOffset = 1723856;

  static bool isLeapYear(int etYear) => etYear % 4 == 3;

  static int daysInMonth(int etYear, int etMonth) {
    if (etMonth == 13) return isLeapYear(etYear) ? 6 : 5;
    return 30;
  }

  static int _gregorianToJdn(int year, int month, int day) {
    final a = (14 - month) ~/ 12;
    final y = year + 4800 - a;
    final m = month + 12 * a - 3;
    return day +
        ((153 * m + 2) ~/ 5) +
        365 * y +
        (y ~/ 4) -
        (y ~/ 100) +
        (y ~/ 400) -
        32045;
  }

  static DateTime _jdnToGregorian(int jdn) {
    final f = jdn + 1401 + (((4 * jdn + 274277) ~/ 146097) * 3) ~/ 4 - 38;
    final e = 4 * f + 3;
    final g = (e % 1461) ~/ 4;
    final h = 5 * g + 2;
    final day = (h % 153) ~/ 5 + 1;
    final month = ((h ~/ 153 + 2) % 12) + 1;
    final year = (e ~/ 1461) - 4716 + ((12 + 2 - month) ~/ 12);
    return DateTime(year, month, day);
  }

  int toJdn() =>
      _ethiopicOffset +
      365 +
      365 * (year - 1) +
      (year ~/ 4) +
      30 * month +
      day -
      31;

  factory EtDate.fromJdn(int jdn) {
    final diff = jdn - _ethiopicOffset;
    final r = diff % 1461;
    final n = (r % 365) + 365 * (r ~/ 1460);
    final year = 4 * (diff ~/ 1461) + (r ~/ 365) - (r ~/ 1460);
    final month = (n ~/ 30) + 1;
    final day = (n % 30) + 1;
    return EtDate(year, month, day);
  }

  factory EtDate.fromGregorian(DateTime g) {
    final local = g.isUtc ? g.toLocal() : g;
    return EtDate.fromJdn(_gregorianToJdn(local.year, local.month, local.day));
  }

  DateTime toGregorian() => _jdnToGregorian(toJdn());

  /// Steps by [delta] Ethiopian months across the 13-month year,
  /// clamping [day] to the target month's length.
  EtDate addMonths(int delta) {
    final totalMonths = year * 13 + (month - 1) + delta;
    var nextYear = totalMonths ~/ 13;
    var nextMonthZero = totalMonths % 13;
    if (nextMonthZero < 0) {
      nextMonthZero += 13;
      nextYear -= 1;
    }
    final nextMonth = nextMonthZero + 1;
    final maxDay = daysInMonth(nextYear, nextMonth);
    return EtDate(nextYear, nextMonth, day > maxDay ? maxDay : day);
  }

  int compareTo(EtDate other) {
    if (year != other.year) return year.compareTo(other.year);
    if (month != other.month) return month.compareTo(other.month);
    return day.compareTo(other.day);
  }

  @override
  bool operator ==(Object other) =>
      other is EtDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
}

const List<String> kEtMonthsAm = [
  'መስከረም',
  'ጥቅምት',
  'ኅዳር',
  'ታኅሣሥ',
  'ጥር',
  'የካቲት',
  'መጋቢት',
  'ሚያዝያ',
  'ግንቦት',
  'ሰኔ',
  'ሐምሌ',
  'ነሐሴ',
  'ጳጉሜ',
];

/// Monday-first Amharic short weekday labels.
const List<String> kEtWeekdaysAmShort = [
  'ሰ',
  'ማ',
  'ረ',
  'ሐ',
  'ዓ',
  'ቅ',
  'እ',
];
