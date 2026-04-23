// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EpisodeDto _$EpisodeDtoFromJson(Map<String, dynamic> json) => _EpisodeDto(
  id: json['id'] as String,
  title: json['title'] as String,
  mediaUrl: json['media_url'] as String,
  type: $enumDecode(_$MediaTypeEnumMap, json['type']),
  thumbnailUrl: json['thumbnail_url'] as String?,
  durationMs: (json['duration_ms'] as num?)?.toInt() ?? 0,
  description: json['description'] as String?,
  seriesId: json['series_id'] as String?,
  seriesOrder: (json['series_order'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$EpisodeDtoToJson(_EpisodeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'media_url': instance.mediaUrl,
      'type': _$MediaTypeEnumMap[instance.type]!,
      'thumbnail_url': instance.thumbnailUrl,
      'duration_ms': instance.durationMs,
      'description': instance.description,
      'series_id': instance.seriesId,
      'series_order': instance.seriesOrder,
    };

const _$MediaTypeEnumMap = {MediaType.audio: 'audio', MediaType.video: 'video'};
