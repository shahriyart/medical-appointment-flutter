import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shamsi_date/shamsi_date.dart';

import '../../core/clock.dart';
import '../../core/utils/digits.dart';
import '../../core/utils/jalali_dates.dart';
import '../../router/routes.dart';
import '../appointments/presentation/appointments_screen.dart';
import '../auth/application/session_controller.dart';
import '../auth/data/auth_models.dart';
import '../doctors/application/doctors_controller.dart';
import 'home_controller.dart';

AppUser? _userOf(WidgetRef ref) => switch (ref.watch(sessionProvider)) {
      SignedIn(:final user) => user,
      _ => null,
    };

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(homeTabProvider);
    return Scaffold(
      // فقط تب انتخاب‌شده ساخته می‌شود؛ با هر بازگشت به تب، داده تازه خوانده می‌شود.
      body: switch (tab) {
        0 => const _HomeTab(),
        1 => const AppointmentsScreen(),
        _ => const _AccountTab(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: ref.read(homeTabProvider.notifier).select,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'خانه',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'نوبت‌های من',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'حساب من',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends ConsumerWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = _userOf(ref);
    final name = user?.name.trim() ?? '';
    final today = Jalali.fromDateTime(ref.watch(clockProvider)());
    final specialties = ref.watch(specialtiesProvider).value ?? const <String>[];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            name.isEmpty ? 'سلام' : 'سلام $name',
            key: const Key('homeGreeting'),
            style: theme.textTheme.headlineSmall,
          ),
          Text('امروز: ${formatJalali(today)}'),
          const SizedBox(height: 16),
          TextField(
            key: const Key('homeSearch'),
            readOnly: true,
            onTap: () => context.push(Routes.doctors),
            decoration: const InputDecoration(
              hintText: 'جستجوی پزشک…',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.primaryContainer,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('نوبت‌گیری آنلاین', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  const Text('پزشک را انتخاب کنید و نوبت خود را در چند ثانیه رزرو کنید.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    key: const Key('openDoctors'),
                    onPressed: () => context.push(Routes.doctors),
                    child: const Text('نوبت‌گیری از پزشک'),
                  ),
                ],
              ),
            ),
          ),
          if (specialties.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('تخصص‌ها', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in specialties)
                  ActionChip(
                    key: Key('home-specialty-$s'),
                    label: Text(s),
                    onPressed: () => context.push(
                      Uri(path: Routes.doctors, queryParameters: {'specialty': s}).toString(),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AccountTab extends ConsumerWidget {
  const _AccountTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = _userOf(ref);
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
            const SizedBox(height: 12),
            if (user != null && user.name.trim().isNotEmpty)
              Text(user.name, style: Theme.of(context).textTheme.titleLarge),
            if (user != null) Text(toPersianDigits(user.phone)),
            const SizedBox(height: 24),
            FilledButton.tonal(
              key: const Key('logoutButton'),
              onPressed: ref.read(sessionProvider.notifier).signOut,
              child: const Text('خروج از حساب'),
            ),
          ],
        ),
      ),
    );
  }
}
