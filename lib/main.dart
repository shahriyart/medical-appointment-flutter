import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

void main() {
  // Riverpod 3 به‌صورت پیش‌فرض providerِ خطادار را خودکار retry می‌کند؛ اینجا خاموش است.
  runApp(ProviderScope(retry: (_, _) => null, child: const App()));
}
