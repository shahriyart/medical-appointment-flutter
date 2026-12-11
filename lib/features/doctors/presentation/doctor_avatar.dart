import 'package:material_ui/material_ui.dart';

/// عکس پزشک؛ بدون عکس (یا هنگام بارگذاری/خطا) دایره با حرف اول نام.
class DoctorAvatar extends StatelessWidget {
  const DoctorAvatar({super.key, required this.name, this.photoUrl, this.radius = 28});

  final String name;
  final String? photoUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final url = photoUrl;
    final initial = _Initial(name: name, radius: radius);
    if (url == null || url.isEmpty) return initial;

    final size = radius * 2;
    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: Image.network(
          url,
          key: const Key('doctorPhoto'),
          width: size,
          height: size,
          fit: BoxFit.cover,
          // روی وب اگر هدر CORS برای عکس نباشد، با تگ <img> نمایش داده می‌شود
          webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
          // همین مقدار برای کاهش دیکد در لیست‌های طولانی
          cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
          // تا آماده شدن اولین فریم عکس (و در صورت خطا) حرف اول دیده می‌شود؛
          // loadingBuilder قبل از اولین chunk هنوز progress ندارد و child خالی را نشان می‌داد
          frameBuilder: (_, child, frame, wasSynchronouslyLoaded) =>
              wasSynchronouslyLoaded || frame != null ? child : initial,
          errorBuilder: (_, _, _) => initial,
        ),
      ),
    );
  }
}

class _Initial extends StatelessWidget {
  const _Initial({required this.name, required this.radius});

  final String name;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      child: Text(
        name.characters.first,
        style: TextStyle(fontSize: radius * 0.8, fontWeight: FontWeight.w700),
      ),
    );
  }
}