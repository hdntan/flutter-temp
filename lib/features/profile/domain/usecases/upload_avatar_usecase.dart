import '../entities/profile.dart';
import '../repositories/profile_repository.dart';
import '../../../../core/utils/result.dart';

class UploadAvatarUseCase {
  final ProfileRepository _repo;
  UploadAvatarUseCase(this._repo);
  Future<Result<Profile>> call(String filePath) => _repo.uploadAvatar(filePath);
}
