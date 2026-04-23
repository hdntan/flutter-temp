import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_config.dart';
import '../services/secure_storage_service.dart';
import '../../features/auth/presentation/providers/auth_notifier.dart';

class _PendingRequest {
  final RequestOptions options;
  final ErrorInterceptorHandler handler;
  _PendingRequest(this.options, this.handler);
}

class AuthInterceptor extends Interceptor {
  final Ref _ref;
  final SecureStorageService _storage;
  bool _isRefreshing = false;
  final List<_PendingRequest> _queue = [];

  AuthInterceptor(this._ref, this._storage);

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _storage.getAccessToken();
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }
    if (_isRefreshing) {
      _queue.add(_PendingRequest(err.requestOptions, handler));
      return;
    }
    _isRefreshing = true;
    try {
      final refreshed = await _doRefresh();
      if (refreshed) {
        _retryQueue();
        await _retryRequest(err.requestOptions, handler);
      } else {
        _rejectQueue(err);
        handler.next(err);
        _triggerLogout();
      }
    } catch (_) {
      _rejectQueue(err);
      handler.next(err);
      _triggerLogout();
    } finally {
      _isRefreshing = false;
    }
  }

  Future<bool> _doRefresh() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) return false;
      final dio = Dio(BaseOptions(baseUrl: AppConfig.apiBaseUrl));
      final response = await dio
          .post('/auth/refresh', data: {'refresh_token': refreshToken});
      final data = response.data as Map<String, dynamic>;
      await _storage.setAccessToken(data['access_token'] as String?);
      await _storage.setRefreshToken(data['refresh_token'] as String?);
      return true;
    } catch (_) {
      await _storage.clearTokens();
      return false;
    }
  }

  void _retryQueue() {
    for (final pending in _queue) {
      _retryRequest(pending.options, pending.handler);
    }
    _queue.clear();
  }

  Future<void> _retryRequest(
      RequestOptions options, ErrorInterceptorHandler handler) async {  // ignore: avoid_dynamic_calls
    try {
      final token = await _storage.getAccessToken();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
      final dio = Dio(BaseOptions(baseUrl: AppConfig.apiBaseUrl));
      final response = await dio.fetch(options);
      handler.resolve(response);
    } catch (e) {
      handler.next(e is DioException
          ? e
          : DioException(requestOptions: options, error: e));
    }
  }

  void _rejectQueue(DioException err) {
    for (final pending in _queue) {
      pending.handler.next(err);
    }
    _queue.clear();
  }

  void _triggerLogout() {
    Future.microtask(() => _ref.read(authProvider.notifier).logout());
  }
}
