import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_template/core/config/app_config.dart';
import 'package:flutter_app_template/features/auth/data/datasources/mock_auth_datasource.dart';
import 'package:flutter_app_template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_app_template/features/auth/presentation/providers/auth_notifier.dart';
import 'package:flutter_app_template/features/auth/presentation/providers/auth_state.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_container.dart';

void main() {
  setUp(() => AppConfig.init(Flavor.dev));

  ProviderContainer makeContainer({String? existingToken}) {
    final storage = FakeSecureStorageService();
    if (existingToken != null) {
      storage.setAccessToken(existingToken);
    }
    return createContainer(overrides: [
      authRepositoryProvider.overrideWith((_) => AuthRepositoryImpl(
            mock: MockAuthDataSource(),
            storage: storage,
          )),
    ]);
  }

  group('AuthNotifier', () {
    test('initial state is unauthenticated when no token', () async {
      final container = makeContainer();
      final state = await container.read(authProvider.future);
      expect(state, const AuthState.unauthenticated());
    });

    test('initial state is authenticated when token exists', () async {
      final container = makeContainer(existingToken: 'some-token');
      final state = await container.read(authProvider.future);
      expect(state, isA<Authenticated>());
    });

    test('login with valid credentials → authenticated', () async {
      final container = makeContainer();
      await container.read(authProvider.future);

      await container.read(authProvider.notifier).login('test@example.com', 'password');
      final state = container.read(authProvider);
      expect(state.value, isA<Authenticated>());
    });

    test('login with wrong credentials → error state', () async {
      final container = makeContainer();
      await container.read(authProvider.future);

      await container.read(authProvider.notifier).login('test@example.com', 'wrongpassword');
      expect(container.read(authProvider).hasError, isTrue);
    });

    test('logout → unauthenticated', () async {
      final container = makeContainer(existingToken: 'some-token');
      await container.read(authProvider.future);

      await container.read(authProvider.notifier).logout();
      expect(container.read(authProvider).value, const AuthState.unauthenticated());
    });
  });
}
