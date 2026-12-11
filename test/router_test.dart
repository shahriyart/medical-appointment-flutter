import 'package:flutter_test/flutter_test.dart';
import 'package:medical_appointment_app/features/auth/application/session_controller.dart';
import 'package:medical_appointment_app/features/auth/data/auth_models.dart';
import 'package:medical_appointment_app/router/app_router.dart';

import 'helpers/fakes.dart';

SessionState signedIn({bool completed = false, String role = 'patient'}) =>
    SessionState.signedIn(
      AppUser.fromJson(userJson(completed: completed, role: role)),
    );

void main() {
  test('redirects according to the session', () {
    expect(sessionRedirect(const SessionState.loading(), '/'), Routes.splash);
    expect(sessionRedirect(const SessionState.signedOut(), '/'), Routes.login);
    expect(sessionRedirect(signedIn(), Routes.login), Routes.profile);
    expect(sessionRedirect(signedIn(completed: true), Routes.login), Routes.home);
    expect(sessionRedirect(signedIn(role: 'doctor'), Routes.login), Routes.home);
    expect(sessionRedirect(signedIn(completed: true), Routes.home), isNull);
    expect(sessionRedirect(signedIn(completed: true), '/doctors/5'), isNull);
    expect(sessionRedirect(signedIn(), '/doctors'), Routes.profile);
    expect(sessionRedirect(const SessionState.signedOut(), '/doctors'), Routes.login);
    expect(sessionRedirect(const SessionState.loading(), '/doctors'), Routes.splash);
  });
}
