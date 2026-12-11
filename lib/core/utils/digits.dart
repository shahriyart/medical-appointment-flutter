import 'package:flutter/services.dart';

const _persian = '۰۱۲۳۴۵۶۷۸۹';
const _arabic = '٠١٢٣٤٥٦٧٨٩';

String toEnglishDigits(String input) {
  var out = input;
  for (var i = 0; i < 10; i++) {
    out = out.replaceAll(_persian[i], '$i').replaceAll(_arabic[i], '$i');
  }
  return out;
}

String toPersianDigits(Object input) => input
    .toString()
    .replaceAllMapped(RegExp('[0-9]'), (m) => _persian[int.parse(m[0]!)]);

/// معادل `PhoneNumber::normalize` سرور. خروجی `09xxxxxxxxx` یا null.
String? normalizePhone(String input) {
  var value = toEnglishDigits(input).replaceAll(RegExp(r'[\s\-()]'), '');
  value = value.replaceFirst(RegExp(r'^(?:\+98|0098|98(?=9\d{9}$))'), '0');
  if (RegExp(r'^9\d{9}$').hasMatch(value)) value = '0$value';
  return RegExp(r'^09\d{9}$').hasMatch(value) ? value : null;
}

/// ارقام فارسی/عربی را هنگام تایپ انگلیسی می‌کند. طول متن تغییر نمی‌کند،
/// پس مکان cursor دست‌نخورده می‌ماند.
class EnglishDigitsFormatter extends TextInputFormatter {
  const EnglishDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) =>
      newValue.copyWith(text: toEnglishDigits(newValue.text));
}
