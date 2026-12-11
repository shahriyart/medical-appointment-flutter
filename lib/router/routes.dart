abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';
  static const profile = '/profile';
  static const home = '/';
  static const doctors = '/doctors';

  static const booking = '/booking';
  static const appointments = '/appointments';

  static String doctorPath(int id) => '$doctors/$id';
}
