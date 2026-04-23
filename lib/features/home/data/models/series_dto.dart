import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/author.dart';
import '../../domain/entities/series.dart';
part 'series_dto.freezed.dart';
part 'series_dto.g.dart';

@freezed
abstract class AuthorDto with _$AuthorDto {
  const AuthorDto._();
  const factory AuthorDto({
    required String id,
    required String name,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _AuthorDto;
  factory AuthorDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorDtoFromJson(json);
  Author toEntity() => Author(id: id, name: name, avatarUrl: avatarUrl);
}

@freezed
abstract class SeriesDto with _$SeriesDto {
  const SeriesDto._();
  const factory SeriesDto({
    required String id,
    required String title,
    @JsonKey(name: 'cover_url') String? coverUrl,
    String? description,
    AuthorDto? author,
  }) = _SeriesDto;
  factory SeriesDto.fromJson(Map<String, dynamic> json) =>
      _$SeriesDtoFromJson(json);
  Series toEntity() => Series(
        id: id,
        title: title,
        coverUrl: coverUrl,
        description: description,
        author: author?.toEntity(),
      );
}
