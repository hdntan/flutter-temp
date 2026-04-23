import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_template/core/config/app_config.dart';
import 'package:flutter_app_template/core/utils/result.dart';
import 'package:flutter_app_template/features/auth/data/datasources/mock_auth_datasource.dart';
import 'package:flutter_app_template/features/auth/data/repositories/auth_repository_impl.dart';
import '../../../../helpers/mocks.dart';

void main() {
  late FakeSecureStorageService fakeStorage;
  late AuthRepositoryImpl repo;

  setUp(() {
    AppConfig.init(Flavor.dev);
    fakeStorage = FakeSecureStorageService();
    repo = AuthRepositoryImpl(
      mock: MockAuthDataSource(),
      storage: fakeStorage,
    );
  });

  group('AuthRepositoryImpl (mock mode)', () {
    test('login stores tokens and returns user on success', () async {
      final result = await repo.login('test@example.com', 'password');
      expect(result, isA<Ok<dynamic>>());
      final token = await fakeStorage.getAccessToken();
      expect(token, equals('mock-access-token'));
    });

    test('login fails for wrong credentials', () async {
      final result = await repo.login('test@example.com', 'wrongpass');
      expect(result, isA<Err<dynamic>>());
    });

    test('currentUser returns null when no token stored', () async {
      final result = await repo.currentUser();
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value, isNull);
    });

    test('currentUser returns a user after storing a token', () async {
      await fakeStorage.setAccessToken('some-token');
      final result = await repo.currentUser();
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value, isNotNull);
    });

    test('logout clears tokens', () async {
      await fakeStorage.setAccessToken('token');
      await repo.logout();
      expect(await fakeStorage.getAccessToken(), isNull);
    });
  });
}
