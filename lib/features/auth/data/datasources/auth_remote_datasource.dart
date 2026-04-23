import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/auth_response_dto.dart';
import '../models/auth_tokens_model.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

part 'auth_remote_datasource.g.dart';

class RefreshRequest {
  final String refreshToken;
  RefreshRequest(this.refreshToken);
  Map<String, dynamic> toJson() => {'refresh_token': refreshToken};
}

class ForgotRequest {
  final String email;
  ForgotRequest(this.email);
  Map<String, dynamic> toJson() => {'email': email};
}

@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio, {String? baseUrl}) =
      _AuthRemoteDataSource;

  @POST('/auth/login')
  Future<AuthResponseDto> login(@Body() LoginRequest request);

  @POST('/auth/register')
  Future<AuthResponseDto> register(@Body() RegisterRequest request);

  @POST('/auth/refresh')
  Future<AuthTokensModel> refreshToken(@Body() RefreshRequest request);

  @POST('/auth/forgot')
  Future<void> forgotPassword(@Body() ForgotRequest request);

  @POST('/auth/logout')
  Future<void> logout();
}
