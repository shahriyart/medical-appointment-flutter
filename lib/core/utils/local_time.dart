/// زمان‌های API با offset کلینیک می‌آیند (مثل `2026-12-05T09:00:00+03:30`).
/// ساعت و تاریخ را از خود رشته می‌خوانیم، نه از `DateTime`، تا ساعت‌ها
/// همیشه به وقت کلینیک نمایش داده شوند، حتی اگر منطقه‌ی زمانی گوشی فرق کند.
final _iso = RegExp(r'^(\d{4}-\d{2}-\d{2})T(\d{2}:\d{2})');

/// `YYYY-MM-DD` میلادی
String localDateOf(String iso) => _iso.firstMatch(iso)?[1] ?? '';

/// `HH:mm`
String localTimeOf(String iso) => _iso.firstMatch(iso)?[2] ?? '';

const _weekdays = [
  'شنبه', 'یکشنبه', 'دوشنبه', 'سه‌شنبه', 'چهارشنبه', 'پنجشنبه', 'جمعه',
];

/// نام روز هفته‌ی تاریخ میلادی `YYYY-MM-DD` (هفته از شنبه شروع می‌شود)
String weekdayName(String apiDate) {
  final p = apiDate.split('-').map(int.parse).toList();
  // DateTime.weekday: دوشنبه=1 ... یکشنبه=7
  return _weekdays[(DateTime.utc(p[0], p[1], p[2]).weekday + 1) % 7];
}

String apiDateOf(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
