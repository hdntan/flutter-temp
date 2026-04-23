import 'package:mocktail/mocktail.dart';
import 'package:flutter_app_template/core/services/secure_storage_service.dart';
import 'package:flutter_app_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_app_template/features/home/domain/repositories/content_repository.dart';
import 'package:flutter_app_template/features/profile/domain/repositories/profile_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockContentRepository extends Mock implements ContentRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

// In-memory SecureStorageService that avoids platform channel dependency in tests
class FakeSecureStorageService extends Fake implements SecureStorageService {
  final _data = <String, String>{};

  @override
  Future<String?> getAccessToken() async => _data['access_token'];

  @override
  Future<void> setAccessToken(String? token) async {
    if (token == null) {
      _data.remove('access_token');
    } else {
      _data['access_token'] = token;
    }
  }

  @override
  Future<String?> getRefreshToken() async => _data['refresh_token'];

  @override
  Future<void> setRefreshToken(String? token) async {
    if (token == null) {
      _data.remove('refresh_token');
    } else {
      _data['refresh_token'] = token;
    }
  }

  @override
  Future<void> clearTokens() async {
    _data.remove('access_token');
    _data.remove('refresh_token');
  }
}
