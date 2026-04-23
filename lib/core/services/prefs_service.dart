import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'prefs_service.g.dart';

class PrefsService {
  final SharedPreferences _prefs;
  PrefsService(this._prefs);

  bool get firstLaunch => _prefs.getBool('first_launch') ?? true;
  Future<void> setFirstLaunch(bool v) => _prefs.setBool('first_launch', v);

  String? get themeMode => _prefs.getString('theme_mode');
  Future<void> setThemeMode(String v) => _prefs.setString('theme_mode', v);

  String? get locale => _prefs.getString('locale');
  Future<void> setLocale(String v) => _prefs.setString('locale', v);

  bool? get notificationsEnabled => _prefs.getBool('notifications_enabled');
  Future<void> setNotificationsEnabled(bool v) =>
      _prefs.setBool('notifications_enabled', v);

  String? get cachedProfileJson => _prefs.getString('cached_profile');

  Future<void> setCachedProfileJson(String? v) async {
    if (v == null) {
      await _prefs.remove('cached_profile');
      return;
    }
    await _prefs.setString('cached_profile', v);
  }
}

@Riverpod(keepAlive: true)
Future<PrefsService> prefsService(Ref ref) async {
  final prefs = await SharedPreferences.getInstance();
  return PrefsService(prefs);
}
