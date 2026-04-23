import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_app_template/core/config/app_config.dart';
import 'package:flutter_app_template/core/services/prefs_service.dart';
import 'package:flutter_app_template/core/services/secure_storage_service.dart';
import 'package:flutter_app_template/features/auth/data/datasources/mock_auth_datasource.dart';
import 'package:flutter_app_template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_app_template/features/auth/presentation/providers/auth_notifier.dart';
import 'package:flutter_app_template/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    AppConfig.init(Flavor.dev);
  });

  testWidgets('full auth flow: unauthenticated user sees login screen', (tester) async {
    SharedPreferences.setMockInitialValues({'first_launch': false});
    final prefs = await SharedPreferences.getInstance();
    final storage = _InMemorySecureStorage();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWith((_) => AuthRepositoryImpl(
                mock: MockAuthDataSource(),
                storage: storage,
              )),
          prefsServiceProvider.overrideWith((_) async => PrefsService(prefs)),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.text('Login'), findsWidgets);
  });
}

class _InMemorySecureStorage extends SecureStorageService {
  final _data = <String, String>{};

  @override
  Future<String?> getAccessToken() async => _data['access_token'];
  @override
  Future<void> setAccessToken(String? token) async {
    token == null ? _data.remove('access_token') : (_data['access_token'] = token);
  }
  @override
  Future<String?> getRefreshToken() async => _data['refresh_token'];
  @override
  Future<void> setRefreshToken(String? token) async {
    token == null ? _data.remove('refresh_token') : (_data['refresh_token'] = token);
  }
  @override
  Future<void> clearTokens() async {
    _data.remove('access_token');
    _data.remove('refresh_token');
  }
}
