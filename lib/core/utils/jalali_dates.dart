import 'package:shamsi_date/shamsi_date.dart';

import 'digits.dart';

const jalaliMonthNames = [
  'فروردین', 'اردیبهشت', 'خرداد', 'تیر', 'مرداد', 'شهریور',
  'مهر', 'آبان', 'آذر', 'دی', 'بهمن', 'اسفند',
];

/// تاریخ شمسی -> رشته‌ی میلادی `YYYY-MM-DD` برای API.
String jalaliToApiDate(Jalali date) {
  final g = date.toGregorian();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${g.year}-${two(g.month)}-${two(g.day)}';
}

/// رشته‌ی میلادی `YYYY-MM-DD` از API -> تاریخ شمسی.
Jalali apiDateToJalali(String value) {
  final p = value.split('-').map(int.parse).toList();
  return Gregorian(p[0], p[1], p[2]).toJalali();
}

String formatJalali(Jalali date) =>
    '${toPersianDigits(date.day)} ${jalaliMonthNames[date.month - 1]} '
    '${toPersianDigits(date.year)}';

/// همان قاعده‌ی سرور: بعد از 1900-01-01 و قبل از امروز (به وقت UTC).
bool isValidBirthDate(Jalali date, DateTime now) {
  final g = date.toGregorian();
  final value = DateTime.utc(g.year, g.month, g.day);
  final utc = now.toUtc();
  return value.isAfter(DateTime.utc(1900)) &&
      value.isBefore(DateTime.utc(utc.year, utc.month, utc.day));
}
