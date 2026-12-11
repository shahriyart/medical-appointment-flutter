import 'package:flutter_riverpod/flutter_riverpod.dart';

/// منبع «الان»؛ در تست override می‌شود.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
