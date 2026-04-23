import 'dart:async';
import '../models/auth_response_dto.dart';
import '../models/auth_tokens_model.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';

// Mock data source for dev flavor — returns hardcoded user data
class MockAuthDataSource {
  static final _mockTokens = AuthTokensModel(
    accessToken: 'mock-access-token',
    refreshToken: 'mock-refresh-token',
    expiresAt: DateTime.now().add(const Duration(hours: 1)),
  );
  static const _mockUser =
      UserModel(id: 'mock-001', email: 'test@example.com', name: 'Test User');

  Future<AuthResponseDto> login(LoginRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (request.email == 'test@example.com' &&
        request.password == 'password') {
      return AuthResponseDto(user: _mockUser, tokens: _mockTokens);
    }
    throw Exception('Invalid credentials');
  }

  Future<AuthResponseDto> register(RegisterRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return AuthResponseDto(
      user: UserModel(
        id: 'mock-${DateTime.now().millisecondsSinceEpoch}',
        email: request.email,
        name: request.name,
      ),
      tokens: _mockTokens,
    );
  }

  Future<AuthTokensModel> refreshToken() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _mockTokens;
  }

  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
