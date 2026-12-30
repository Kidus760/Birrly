import 'package:flutter_test/flutter_test.dart';
import 'package:birrly/core/l10n/app_strings.dart';
import 'package:birrly_domain/birrly_domain.dart';

void main() {
  group('Ethiopian Calendar (EtDate) & Amharic Formatting', () {
    test('Known Gregorian <-> Ethiopian date conversions including leap years', () {
      // 2026-12-14 -> Tahsas 5, 2019 EC
      final dec14 = EtDate.fromGregorian(DateTime(2026, 12, 14));
      expect(dec14, const EtDate(2019, 4, 5));
      expect(dec14.toGregorian(), DateTime(2026, 12, 14));

      // 2026-09-11 -> Meskerem 1, 2019 EC
      final ny2019 = EtDate.fromGregorian(DateTime(2026, 9, 11));
      expect(ny2019, const EtDate(2019, 1, 1));
      expect(ny2019.toGregorian(), DateTime(2026, 9, 11));

      // Ethiopian leap year 2015 EC (2015 % 4 == 3): Pagume 6 = 2023-09-11
      expect(EtDate.isLeapYear(2015), true);
      expect(EtDate.daysInMonth(2015, 13), 6);
      final pagume6 = EtDate.fromGregorian(DateTime(2023, 9, 11));
      expect(pagume6, const EtDate(2015, 13, 6));
      expect(pagume6.toGregorian(), DateTime(2023, 9, 11));

      // Next day: 2023-09-12 -> Meskerem 1, 2016 EC
      final ny2016 = EtDate.fromGregorian(DateTime(2023, 9, 12));
      expect(ny2016, const EtDate(2016, 1, 1));
      expect(ny2016.toGregorian(), DateTime(2023, 9, 12));

      // Non-leap year 2016 EC: Pagume 5 = 2024-09-10, Meskerem 1 2017 = 2024-09-11
      expect(EtDate.isLeapYear(2016), false);
      expect(EtDate.daysInMonth(2016, 13), 5);
      expect(EtDate.fromGregorian(DateTime(2024, 9, 10)), const EtDate(2016, 13, 5));
      expect(EtDate.fromGregorian(DateTime(2024, 9, 11)), const EtDate(2017, 1, 1));
    });

    test('Round-trip conversion across 1,500 consecutive days', () {
      var d = DateTime(2022, 1, 1);
      for (var i = 0; i < 1500; i++) {
        final et = EtDate.fromGregorian(d);
        expect(et.toGregorian(), d);
        d = DateTime(d.year, d.month, d.day + 1);
      }
    });

    test('addMonths steps cleanly across all 13 months including Pagume', () {
      const m1 = EtDate(2019, 1, 15);
      expect(m1.addMonths(-1), const EtDate(2018, 13, 5)); // 2018 not leap -> clamped to 5
      expect(m1.addMonths(-2), const EtDate(2018, 12, 15));
      expect(const EtDate(2015, 12, 30).addMonths(1), const EtDate(2015, 13, 6)); // 2015 is leap
      expect(const EtDate(2015, 13, 6).addMonths(1), const EtDate(2016, 1, 6));
    });

    test('AppStrings formats Ethiopian Calendar in Amharic and Gregorian in English', () {
      const en = AppStrings('en');
      const am = AppStrings('am');
      final dt = DateTime(2026, 12, 14, 9, 30);

      expect(en.formatDayMonth(dt), '14 Dec');
      expect(en.formatMonthYear(dt), 'Dec 2026');
      expect(en.formatDate(dt.toIso8601String()), '14 Dec 2026');

      expect(am.formatDayMonth(dt), 'ታኅሣሥ 5');
      expect(am.formatMonthYear(dt), 'ታኅሣሥ 2019');
      expect(am.formatDate(dt.toIso8601String()), 'ታኅሣሥ 5 2019');
    });
  });
}
