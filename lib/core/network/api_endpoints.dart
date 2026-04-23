abstract class ApiEndpoints {
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const refresh = '/auth/refresh';
  static const logout = '/auth/logout';
  static const forgotPassword = '/auth/forgot';
  static const profile = '/profile';
  static const profileAvatar = '/profile/avatar';
  static const series = '/series';

  static String seriesDetail(String id) => '/series/$id';
  static String seriesEpisodes(String id) => '/series/$id/episodes';
}
