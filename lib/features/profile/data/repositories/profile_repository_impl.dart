import 'package:dio/dio.dart';
import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/update_profile_request.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remote;
  ProfileRepositoryImpl(this._remote);

  @override
  Future<Result<Profile>> getProfile() async {
    try {
      final model = await _remote.getProfile();
      return Ok(model.toEntity());
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return const Err(AuthFailure());
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<Profile>> updateProfile({String? displayName, String? bio}) async {
    try {
      final model = await _remote.updateProfile(
          UpdateProfileRequest(displayName: displayName, bio: bio));
      return Ok(model.toEntity());
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return const Err(AuthFailure());
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<Profile>> uploadAvatar(String filePath) async {
    try {
      final file = await MultipartFile.fromFile(filePath);
      final model = await _remote.uploadAvatar(file);
      return Ok(model.toEntity());
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return const Err(AuthFailure());
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}
