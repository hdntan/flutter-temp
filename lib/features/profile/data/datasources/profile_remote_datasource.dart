import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/profile_model.dart';
import '../models/update_profile_request.dart';
part 'profile_remote_datasource.g.dart';

@RestApi()
abstract class ProfileRemoteDataSource {
  factory ProfileRemoteDataSource(Dio dio, {String? baseUrl}) =
      _ProfileRemoteDataSource;

  @GET('/profile')
  Future<ProfileModel> getProfile();

  @PUT('/profile')
  Future<ProfileModel> updateProfile(@Body() UpdateProfileRequest request);

  @POST('/profile/avatar')
  @MultiPart()
  Future<ProfileModel> uploadAvatar(
      @Part(name: 'avatar') MultipartFile file);
}
