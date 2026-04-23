import 'package:dio/dio.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/secure_storage_service.dart';
import '../../../../core/config/app_config.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/mock_auth_datasource.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource? _remote;
  final MockAuthDataSource? _mock;
  final SecureStorageService _storage;

  AuthRepositoryImpl({
    AuthRemoteDataSource? remote,
    MockAuthDataSource? mock,
    required SecureStorageService storage,
  })  : _remote = remote,
        _mock = mock,
        _storage = storage;

  @override
  Future<Result<User>> login(String email, String password) async {
    try {
      final response = AppConfig.useMock
          ? await _mock!.login(LoginRequest(email: email, password: password))
          : await _remote!
              .login(LoginRequest(email: email, password: password));
      await _storage.setAccessToken(response.tokens.accessToken);
      await _storage.setRefreshToken(response.tokens.refreshToken);
      return Ok(response.user.toEntity());
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<User>> register(
      String email, String password, String name) async {
    try {
      final response = AppConfig.useMock
          ? await _mock!.register(
              RegisterRequest(email: email, password: password, name: name))
          : await _remote!.register(
              RegisterRequest(email: email, password: password, name: name));
      await _storage.setAccessToken(response.tokens.accessToken);
      await _storage.setRefreshToken(response.tokens.refreshToken);
      return Ok(response.user.toEntity());
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      if (!AppConfig.useMock) await _remote!.logout();
      await _storage.clearTokens();
      return const Ok(null);
    } catch (_) {
      await _storage.clearTokens();
      return const Ok(null);
    }
  }

  @override
  Future<Result<User?>> currentUser() async {
    final token = await _storage.getAccessToken();
    if (token == null) return const Ok(null);
    // Minimal placeholder — profile feature fetches full user in Phase 05
    return const Ok(User(id: 'cached', email: ''));
  }

  @override
  Future<Result<void>> refresh() async {
    try {
      if (AppConfig.useMock) {
        await _mock!.refreshToken();
        return const Ok(null);
      }
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) return const Err(AuthFailure());
      final tokens =
          await _remote!.refreshToken(RefreshRequest(refreshToken));
      await _storage.setAccessToken(tokens.accessToken);
      await _storage.setRefreshToken(tokens.refreshToken);
      return const Ok(null);
    } catch (_) {
      return const Err(AuthFailure());
    }
  }

  @override
  Future<Result<void>> forgotPassword(String email) async {
    try {
      if (AppConfig.useMock) {
        await _mock!.forgotPassword(email);
      } else {
        await _remote!.forgotPassword(ForgotRequest(email));
      }
      return const Ok(null);
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  Failure _mapDioError(DioException e) {
    if (e.response?.statusCode == 401) return const AuthFailure();
    if (e.response?.statusCode != null) {
      return ServerFailure(e.response!.statusCode!);
    }
    return const NetworkFailure();
  }
}
