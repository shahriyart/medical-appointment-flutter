import 'package:material_ui/material_ui.dart';

/// تا زمان اضافه شدن عکس پزشک: دایره با حرف اول نام.
class DoctorAvatar extends StatelessWidget {
  const DoctorAvatar({super.key, required this.name, this.radius = 28});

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
