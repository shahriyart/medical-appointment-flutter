import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/application/session_controller.dart';
import '../features/appointments/presentation/appointments_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/booking/presentation/booking_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/doctors/presentation/doctor_detail_screen.dart';
import '../features/doctors/presentation/doctors_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import 'routes.dart';

export 'routes.dart';

/// تابع خالص؛ جداگانه تست می‌شود.
/// وارد شده با پروفایل کامل می‌تواند به هر صفحه‌ی داخلی برود؛ فقط از صفحه‌های
/// splash، login و profile به home برگردانده می‌شود.
String? sessionRedirect(SessionState session, String location) {
  const entryPages = {Routes.splash, Routes.login, Routes.profile};
  switch (session) {
    case SessionLoading() || RestoreFailed():
      return location == Routes.splash ? null : Routes.splash;
    case SignedOut():
      return location == Routes.login ? null : Routes.login;
    case SignedIn(:final user):
      if (user.needsProfile) {
        return location == Routes.profile ? null : Routes.profile;
      }
      return entryPages.contains(location) ? Routes.home : null;
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  // GoRouter فقط یک بار ساخته می‌شود؛ با این Listenable دوباره redirect می‌کند
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (_, state) =>
        sessionRedirect(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(path: Routes.profile, builder: (_, _) => const ProfileScreen()),
      GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
      GoRoute(path: Routes.booking, builder: (_, _) => const BookingScreen()),
      GoRoute(path: Routes.appointments, builder: (_, _) => const AppointmentsScreen()),
      GoRoute(
        path: Routes.doctors,
        builder: (_, state) => DoctorsScreen(
          initialSpecialty: state.uri.queryParameters['specialty'],
        ),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '');
              return id == null
                  ? const DoctorsScreen()
                  : DoctorDetailScreen(id: id);
            },
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
