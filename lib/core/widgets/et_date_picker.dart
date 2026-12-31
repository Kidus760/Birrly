import 'package:flutter/material.dart';
import 'package:birrly/core/l10n/app_strings.dart';
import 'package:birrly_domain/birrly_domain.dart';
import 'package:birrly/app/theme.dart';
import 'package:birrly/core/widgets/common.dart';

/// Shows an Ethiopian Calendar picker when in Amharic (`tr.isAm`), or
/// Material's standard Gregorian `showDatePicker` when in English.
Future<DateTime?> showBirrlyDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  if (!context.tr.isAm) {
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }
  return showDialog<DateTime>(
    context: context,
    builder: (_) => _EtDatePickerDialog(
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  );
}

class _EtDatePickerDialog extends StatefulWidget {
  const _EtDatePickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<_EtDatePickerDialog> createState() => _EtDatePickerDialogState();
}

class _EtDatePickerDialogState extends State<_EtDatePickerDialog> {
  late EtDate _firstEt;
  late EtDate _lastEt;
  late EtDate _selectedEt;
  late int _viewYear;
  late int _viewMonth;
  bool _pickingMonthYear = false;

  @override
  void initState() {
    super.initState();
    _firstEt = EtDate.fromGregorian(widget.firstDate);
    _lastEt = EtDate.fromGregorian(widget.lastDate);
    var initEt = EtDate.fromGregorian(widget.initialDate);
    if (initEt.compareTo(_firstEt) < 0) initEt = _firstEt;
    if (initEt.compareTo(_lastEt) > 0) initEt = _lastEt;
    _selectedEt = initEt;
    _viewYear = initEt.year;
    _viewMonth = initEt.month;
  }

  bool _isInRange(EtDate d) =>
      d.compareTo(_firstEt) >= 0 && d.compareTo(_lastEt) <= 0;

  bool _canStepMonth(int delta) {
    final target = EtDate(_viewYear, _viewMonth, 1).addMonths(delta);
    final firstMonth = EtDate(_firstEt.year, _firstEt.month, 1);
    final lastMonth = EtDate(_lastEt.year, _lastEt.month, 1);
    return target.compareTo(firstMonth) >= 0 && target.compareTo(lastMonth) <= 0;
  }

  void _stepMonth(int delta) {
    if (!_canStepMonth(delta)) return;
    final target = EtDate(_viewYear, _viewMonth, 1).addMonths(delta);
    setState(() {
      _viewYear = target.year;
      _viewMonth = target.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BirrlyColors>() ?? BirrlyColors.light;
    final tr = context.tr;
    final todayEt = EtDate.fromGregorian(DateTime.now());

    return Dialog(
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr.etCalendarTitle,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: colors.muted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${kEtMonthsAm[_selectedEt.month - 1]} ${_selectedEt.day} ${_selectedEt.year}',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: 14),
            Divider(height: 1, color: colors.divider),
            const SizedBox(height: 12),

            // Month & Year Header
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(() => _pickingMonthYear = !_pickingMonthYear),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${kEtMonthsAm[_viewMonth - 1]} $_viewYear',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: colors.ink,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _pickingMonthYear
                              ? Icons.arrow_drop_up_rounded
                              : Icons.arrow_drop_down_rounded,
                          color: colors.ink,
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (!_pickingMonthYear) ...[
                  IconButton(
                    icon: Icon(
                      Icons.chevron_left_rounded,
                      color: _canStepMonth(-1) ? colors.ink : colors.muted,
                    ),
                    onPressed: _canStepMonth(-1) ? () => _stepMonth(-1) : null,
                    visualDensity: VisualDensity.compact,
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.chevron_right_rounded,
                      color: _canStepMonth(1) ? colors.ink : colors.muted,
                    ),
                    onPressed: _canStepMonth(1) ? () => _stepMonth(1) : null,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),

            if (_pickingMonthYear)
              _buildMonthYearGrid(colors)
            else
              _buildDayGrid(colors, todayEt),

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    tr.cancel,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      color: colors.muted,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 110,
                  child: PrimaryButton(
                    label: tr.selectDateBtn,
                    height: 40,
                    onPressed: () => Navigator.of(context).pop(_selectedEt.toGregorian()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthYearGrid(BirrlyColors colors) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Year stepper
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(
                Icons.chevron_left_rounded,
                color: _viewYear > _firstEt.year ? colors.ink : colors.muted,
              ),
              onPressed: _viewYear > _firstEt.year
                  ? () => setState(() => _viewYear--)
                  : null,
            ),
            Text(
              '$_viewYear',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.chevron_right_rounded,
                color: _viewYear < _lastEt.year ? colors.ink : colors.muted,
              ),
              onPressed: _viewYear < _lastEt.year
                  ? () => setState(() => _viewYear++)
                  : null,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var m = 1; m <= 13; m++)
              Builder(builder: (context) {
                final monthEnd = EtDate(_viewYear, m, EtDate.daysInMonth(_viewYear, m));
                final monthStart = EtDate(_viewYear, m, 1);
                final enabled = monthEnd.compareTo(_firstEt) >= 0 &&
                    monthStart.compareTo(_lastEt) <= 0;
                final isCurrent = m == _viewMonth;
                return InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: enabled
                      ? () => setState(() {
                            _viewMonth = m;
                            _pickingMonthYear = false;
                          })
                      : null,
                  child: Container(
                    width: 82,
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isCurrent ? colors.btnPrimary : colors.inner,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      kEtMonthsAm[m - 1],
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
                        color: !enabled
                            ? colors.muted.withValues(alpha: 0.4)
                            : (isCurrent ? colors.onBtnPrimary : colors.ink),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              }),
          ],
        ),
      ],
    );
  }

  Widget _buildDayGrid(BirrlyColors colors, EtDate todayEt) {
    final firstOfMonth = EtDate(_viewYear, _viewMonth, 1);
    final leadingBlanks = firstOfMonth.toGregorian().weekday - 1; // 0..6 (Mon..Sun)
    final daysCount = EtDate.daysInMonth(_viewYear, _viewMonth);
    final totalCells = leadingBlanks + daysCount;
    final rows = (totalCells / 7).ceil();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            for (final wd in kEtWeekdaysAmShort)
              Expanded(
                child: Center(
                  child: Text(
                    wd,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colors.muted,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (var r = 0; r < rows; r++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                for (var c = 0; c < 7; c++)
                  Expanded(
                    child: _buildDayCell(
                      colors,
                      todayEt,
                      r * 7 + c - leadingBlanks + 1,
                      daysCount,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildDayCell(
    BirrlyColors colors,
    EtDate todayEt,
    int dayNum,
    int daysCount,
  ) {
    if (dayNum < 1 || dayNum > daysCount) {
      return const SizedBox(height: 36);
    }
    final candidate = EtDate(_viewYear, _viewMonth, dayNum);
    final enabled = _isInRange(candidate);
    final isSelected = candidate == _selectedEt;
    final isToday = candidate == todayEt;

    return GestureDetector(
      onTap: enabled ? () => setState(() => _selectedEt = candidate) : null,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 36,
        margin: const EdgeInsets.all(2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? colors.btnPrimary : Colors.transparent,
          shape: BoxShape.circle,
          border: isToday && !isSelected
              ? Border.all(color: colors.pine, width: 1.5)
              : null,
        ),
        child: Text(
          '$dayNum',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            fontWeight: isSelected || isToday ? FontWeight.w600 : FontWeight.w500,
            color: !enabled
                ? colors.muted.withValues(alpha: 0.35)
                : isSelected
                    ? colors.onBtnPrimary
                    : isToday
                        ? colors.pine
                        : colors.ink,
          ),
        ),
      ),
    );
  }
}
