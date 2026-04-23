// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthorDto _$AuthorDtoFromJson(Map<String, dynamic> json) => _AuthorDto(
  id: json['id'] as String,
  name: json['name'] as String,
  avatarUrl: json['avatar_url'] as String?,
);

Map<String, dynamic> _$AuthorDtoToJson(_AuthorDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
    };

_SeriesDto _$SeriesDtoFromJson(Map<String, dynamic> json) => _SeriesDto(
  id: json['id'] as String,
  title: json['title'] as String,
  coverUrl: json['cover_url'] as String?,
  description: json['description'] as String?,
  author: json['author'] == null
      ? null
      : AuthorDto.fromJson(json['author'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SeriesDtoToJson(_SeriesDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cover_url': instance.coverUrl,
      'description': instance.description,
      'author': instance.author,
    };
