import '../entities/profile.dart';
import '../repositories/profile_repository.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/errors/failure.dart';

class UpdateProfileUseCase {
  final ProfileRepository _repo;
  UpdateProfileUseCase(this._repo);

  Future<Result<Profile>> call({String? displayName, String? bio}) {
    if (displayName != null && displayName.trim().isEmpty) {
      return Future.value(const Err(ValidationFailure('Display name cannot be empty')));
    }
    return _repo.updateProfile(displayName: displayName, bio: bio);
  }
}
