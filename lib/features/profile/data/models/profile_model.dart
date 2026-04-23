import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/profile.dart';
part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();
  const factory ProfileModel({
    required String id,
    required String email,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    String? bio,
  }) = _ProfileModel;
  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
  Profile toEntity() => Profile(id: id, email: email, displayName: displayName, avatarUrl: avatarUrl, bio: bio);
}
