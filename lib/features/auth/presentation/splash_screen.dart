import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../application/session_controller.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    final controller = ref.read(sessionProvider.notifier);
    return Scaffold(
      body: Center(
        child: switch (session) {
          RestoreFailed(:final message) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: controller.restore,
                  child: const Text('تلاش دوباره'),
                ),
                TextButton(
                  onPressed: controller.signOut,
                  child: const Text('خروج از حساب'),
                ),
              ],
            ),
          _ => const CircularProgressIndicator(),
        },
      ),
    );
  }
}
