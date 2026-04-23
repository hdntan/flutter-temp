abstract class RouteNames {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const forgotPassword = '/auth/forgot';
  static const home = '/home';
  static const profile = '/profile';
  static const settings = '/settings';
  static const playerFull = '/player/full';

  static String seriesDetail(String id) => '/home/series/$id';
}
