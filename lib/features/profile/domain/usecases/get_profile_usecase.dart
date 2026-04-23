import '../entities/profile.dart';
import '../repositories/profile_repository.dart';
import '../../../../core/utils/result.dart';

class GetProfileUseCase {
  final ProfileRepository _repo;
  GetProfileUseCase(this._repo);
  Future<Result<Profile>> call() => _repo.getProfile();
}
