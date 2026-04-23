import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'secure_storage_service.g.dart';

class SecureStorageService {
  final _storage = const FlutterSecureStorage();

  Future<String?> getAccessToken() => _storage.read(key: 'access_token');

  Future<void> setAccessToken(String? token) async {
    if (token == null) {
      await _storage.delete(key: 'access_token');
      return;
    }
    await _storage.write(key: 'access_token', value: token);
  }

  Future<String?> getRefreshToken() => _storage.read(key: 'refresh_token');

  Future<void> setRefreshToken(String? token) async {
    if (token == null) {
      await _storage.delete(key: 'refresh_token');
      return;
    }
    await _storage.write(key: 'refresh_token', value: token);
  }

  Future<void> clearTokens() async {
    await _storage.delete(key: 'access_token');
    await _storage.delete(key: 'refresh_token');
  }
}

@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) =>
    SecureStorageService();
