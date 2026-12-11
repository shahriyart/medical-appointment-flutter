import 'digits.dart';

/// مبلغ به ریال با جداکننده‌ی هزارگان و ارقام فارسی. مثال: `۵۰۰٬۰۰۰ ریال`
String formatRial(int amount) {
  final grouped = amount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '٬',
      );
  return '${toPersianDigits(grouped)} ریال';
}
