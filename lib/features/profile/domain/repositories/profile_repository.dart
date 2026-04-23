import '../entities/profile.dart';
import '../../../../core/utils/result.dart';

abstract class ProfileRepository {
  Future<Result<Profile>> getProfile();
  Future<Result<Profile>> updateProfile({String? displayName, String? bio});
  Future<Result<Profile>> uploadAvatar(String filePath);
}
