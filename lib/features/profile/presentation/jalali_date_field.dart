import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../../core/utils/digits.dart';
import '../../../core/utils/jalali_dates.dart';

/// انتخاب تاریخ شمسی با سه لیست (سال، ماه، روز).
class JalaliDateValue {
  const JalaliDateValue({this.year, this.month, this.day});

  final int? year;
  final int? month;
  final int? day;

  bool get isEmpty => year == null && month == null && day == null;

  Jalali? get date => year == null || month == null || day == null
      ? null
      : Jalali(year!, month!, day!);
}

class JalaliDateField extends StatelessWidget {
  const JalaliDateField({
    super.key,
    required this.value,
    required this.onChanged,
    required this.currentYear,
    this.errorText,
  });

  final JalaliDateValue value;
  final ValueChanged<JalaliDateValue> onChanged;
  final int currentYear;
  final String? errorText;

  static const _firstYear = 1279; // بعد از 1900-01-01

  int _daysIn(int? year, int? month) {
    if (month == null) return 31;
    // بدون سال، اسفند ۳۰ روزه فرض می‌شود
    return Jalali(year ?? 1403, month).monthLength;
  }

  void _emit(int? y, int? m, int? d) {
    final day = d == null ? null : min(d, _daysIn(y, m));
    onChanged(JalaliDateValue(year: y, month: m, day: day));
  }

  Widget _dropdown(
    String label,
    Key key,
    int? selected,
    Iterable<int> items,
    String Function(int) text,
    ValueChanged<int?> onPick,
  ) {
    return InputDecorator(
      decoration: InputDecoration(labelText: label),
      isEmpty: selected == null,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          key: key,
          isDense: true,
          isExpanded: true,
          value: selected,
          items: [
            for (final i in items)
              DropdownMenuItem(value: i, child: Text(text(i))),
          ],
          onChanged: onPick,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final v = value;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'تاریخ تولد (اختیاری)',
        border: InputBorder.none,
        errorText: errorText,
        contentPadding: const EdgeInsets.only(top: 16),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _dropdown(
              'روز',
              const Key('birthDay'),
              v.day,
              List.generate(_daysIn(v.year, v.month), (i) => i + 1),
              toPersianDigits,
              (d) => _emit(v.year, v.month, d),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: _dropdown(
              'ماه',
              const Key('birthMonth'),
              v.month,
              List.generate(12, (i) => i + 1),
              (m) => jalaliMonthNames[m - 1],
              (m) => _emit(v.year, m, v.day),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: _dropdown(
              'سال',
              const Key('birthYear'),
              v.year,
              List.generate(currentYear - _firstYear + 1, (i) => currentYear - i),
              toPersianDigits,
              (y) => _emit(y, v.month, v.day),
            ),
          ),
        ],
      ),
    );
  }
}
