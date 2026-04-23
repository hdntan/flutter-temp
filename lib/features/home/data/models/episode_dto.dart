import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/media_type.dart';
import '../../domain/entities/episode.dart';
part 'episode_dto.freezed.dart';
part 'episode_dto.g.dart';

@freezed
abstract class EpisodeDto with _$EpisodeDto {
  const EpisodeDto._();
  const factory EpisodeDto({
    required String id,
    required String title,
    @JsonKey(name: 'media_url') required String mediaUrl,
    required MediaType type,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    @JsonKey(name: 'duration_ms') @Default(0) int durationMs,
    String? description,
    @JsonKey(name: 'series_id') String? seriesId,
    @JsonKey(name: 'series_order') @Default(0) int seriesOrder,
  }) = _EpisodeDto;
  factory EpisodeDto.fromJson(Map<String, dynamic> json) =>
      _$EpisodeDtoFromJson(json);
  Episode toEntity() => Episode(
        id: id,
        title: title,
        mediaUrl: mediaUrl,
        type: type,
        thumbnailUrl: thumbnailUrl,
        durationMs: durationMs,
        description: description,
        seriesId: seriesId,
        seriesOrder: seriesOrder,
      );
}
