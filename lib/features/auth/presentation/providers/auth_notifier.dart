import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/forgot_password_usecase.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/mock_auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/di/providers.dart';
import 'auth_state.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
AuthRepositoryImpl authRepository(Ref ref) {
  final storage = ref.watch(secureStorageServiceProvider);
  if (AppConfig.useMock) {
    return AuthRepositoryImpl(mock: MockAuthDataSource(), storage: storage);
  }
  final dio = ref.watch(dioClientProvider);
  return AuthRepositoryImpl(remote: AuthRemoteDataSource(dio), storage: storage);
}

@Riverpod(keepAlive: true)
LoginUseCase loginUseCase(Ref ref) =>
    LoginUseCase(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
RegisterUseCase registerUseCase(Ref ref) =>
    RegisterUseCase(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
LogoutUseCase logoutUseCase(Ref ref) =>
    LogoutUseCase(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
ForgotPasswordUseCase forgotPasswordUseCase(Ref ref) =>
    ForgotPasswordUseCase(ref.watch(authRepositoryProvider));

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<AuthState> build() async {
    final result = await ref.read(authRepositoryProvider).currentUser();
    return result.when(
      ok: (user) => user == null
          ? const AuthState.unauthenticated()
          : AuthState.authenticated(user),
      err: (_) => const AuthState.unauthenticated(),
    );
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    final result =
        await ref.read(loginUseCaseProvider).call(email, password);
    state = result.when(
      ok: (user) => AsyncData(AuthState.authenticated(user)),
      err: (f) => AsyncError(f, StackTrace.current),
    );
  }

  Future<void> register(String email, String password, String name) async {
    state = const AsyncLoading();
    final result =
        await ref.read(registerUseCaseProvider).call(email, password, name);
    state = result.when(
      ok: (user) => AsyncData(AuthState.authenticated(user)),
      err: (f) => AsyncError(f, StackTrace.current),
    );
  }

  Future<void> logout() async {
    await ref.read(logoutUseCaseProvider).call();
    state = const AsyncData(AuthState.unauthenticated());
  }

  Future<void> forgotPassword(String email) async {
    state = const AsyncLoading();
    final result =
        await ref.read(forgotPasswordUseCaseProvider).call(email);
    state = result.when(
      ok: (_) => const AsyncData(AuthState.unauthenticated()),
      err: (f) => AsyncError(f, StackTrace.current),
    );
  }
}
