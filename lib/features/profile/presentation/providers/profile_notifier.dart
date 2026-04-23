import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/profile.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/upload_avatar_usecase.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/errors/app_exception.dart';
part 'profile_notifier.g.dart';

@Riverpod(keepAlive: true)
ProfileRepositoryImpl profileRepository(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepositoryImpl(ProfileRemoteDataSource(dio));
}

@Riverpod(keepAlive: true)
GetProfileUseCase getProfileUseCase(Ref ref) =>
    GetProfileUseCase(ref.watch(profileRepositoryProvider));

@Riverpod(keepAlive: true)
UpdateProfileUseCase updateProfileUseCase(Ref ref) =>
    UpdateProfileUseCase(ref.watch(profileRepositoryProvider));

@Riverpod(keepAlive: true)
UploadAvatarUseCase uploadAvatarUseCase(Ref ref) =>
    UploadAvatarUseCase(ref.watch(profileRepositoryProvider));

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  Future<Profile> build() async {
    final result = await ref.read(getProfileUseCaseProvider).call();
    return result.when(ok: (p) => p, err: (f) => throw AppException(f));
  }

  Future<void> saveProfile({String? displayName, String? bio}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(updateProfileUseCaseProvider)
        .call(displayName: displayName, bio: bio);
    state = result.when(
      ok: AsyncData.new,
      err: (f) => AsyncError(AppException(f), StackTrace.current),
    );
  }

  Future<void> uploadAvatar(String filePath) async {
    state = const AsyncLoading();
    final result =
        await ref.read(uploadAvatarUseCaseProvider).call(filePath);
    state = result.when(
      ok: AsyncData.new,
      err: (f) => AsyncError(AppException(f), StackTrace.current),
    );
  }
}
