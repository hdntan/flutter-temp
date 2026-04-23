// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'episode_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EpisodeDto {

 String get id; String get title;@JsonKey(name: 'media_url') String get mediaUrl; MediaType get type;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'duration_ms') int get durationMs; String? get description;@JsonKey(name: 'series_id') String? get seriesId;@JsonKey(name: 'series_order') int get seriesOrder;
/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeDtoCopyWith<EpisodeDto> get copyWith => _$EpisodeDtoCopyWithImpl<EpisodeDto>(this as EpisodeDto, _$identity);

  /// Serializes this EpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.type, type) || other.type == type)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.description, description) || other.description == description)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.seriesOrder, seriesOrder) || other.seriesOrder == seriesOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,mediaUrl,type,thumbnailUrl,durationMs,description,seriesId,seriesOrder);

@override
String toString() {
  return 'EpisodeDto(id: $id, title: $title, mediaUrl: $mediaUrl, type: $type, thumbnailUrl: $thumbnailUrl, durationMs: $durationMs, description: $description, seriesId: $seriesId, seriesOrder: $seriesOrder)';
}


}

/// @nodoc
abstract mixin class $EpisodeDtoCopyWith<$Res>  {
  factory $EpisodeDtoCopyWith(EpisodeDto value, $Res Function(EpisodeDto) _then) = _$EpisodeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title,@JsonKey(name: 'media_url') String mediaUrl, MediaType type,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'duration_ms') int durationMs, String? description,@JsonKey(name: 'series_id') String? seriesId,@JsonKey(name: 'series_order') int seriesOrder
});




}
/// @nodoc
class _$EpisodeDtoCopyWithImpl<$Res>
    implements $EpisodeDtoCopyWith<$Res> {
  _$EpisodeDtoCopyWithImpl(this._self, this._then);

  final EpisodeDto _self;
  final $Res Function(EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? mediaUrl = null,Object? type = null,Object? thumbnailUrl = freezed,Object? durationMs = null,Object? description = freezed,Object? seriesId = freezed,Object? seriesOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mediaUrl: null == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,seriesOrder: null == seriesOrder ? _self.seriesOrder : seriesOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeDto].
extension EpisodeDtoPatterns on EpisodeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'media_url')  String mediaUrl,  MediaType type, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_ms')  int durationMs,  String? description, @JsonKey(name: 'series_id')  String? seriesId, @JsonKey(name: 'series_order')  int seriesOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.id,_that.title,_that.mediaUrl,_that.type,_that.thumbnailUrl,_that.durationMs,_that.description,_that.seriesId,_that.seriesOrder);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'media_url')  String mediaUrl,  MediaType type, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_ms')  int durationMs,  String? description, @JsonKey(name: 'series_id')  String? seriesId, @JsonKey(name: 'series_order')  int seriesOrder)  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto():
return $default(_that.id,_that.title,_that.mediaUrl,_that.type,_that.thumbnailUrl,_that.durationMs,_that.description,_that.seriesId,_that.seriesOrder);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title, @JsonKey(name: 'media_url')  String mediaUrl,  MediaType type, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'duration_ms')  int durationMs,  String? description, @JsonKey(name: 'series_id')  String? seriesId, @JsonKey(name: 'series_order')  int seriesOrder)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeDto() when $default != null:
return $default(_that.id,_that.title,_that.mediaUrl,_that.type,_that.thumbnailUrl,_that.durationMs,_that.description,_that.seriesId,_that.seriesOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeDto extends EpisodeDto {
  const _EpisodeDto({required this.id, required this.title, @JsonKey(name: 'media_url') required this.mediaUrl, required this.type, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'duration_ms') this.durationMs = 0, this.description, @JsonKey(name: 'series_id') this.seriesId, @JsonKey(name: 'series_order') this.seriesOrder = 0}): super._();
  factory _EpisodeDto.fromJson(Map<String, dynamic> json) => _$EpisodeDtoFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey(name: 'media_url') final  String mediaUrl;
@override final  MediaType type;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
@override@JsonKey(name: 'duration_ms') final  int durationMs;
@override final  String? description;
@override@JsonKey(name: 'series_id') final  String? seriesId;
@override@JsonKey(name: 'series_order') final  int seriesOrder;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeDtoCopyWith<_EpisodeDto> get copyWith => __$EpisodeDtoCopyWithImpl<_EpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.type, type) || other.type == type)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.description, description) || other.description == description)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.seriesOrder, seriesOrder) || other.seriesOrder == seriesOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,mediaUrl,type,thumbnailUrl,durationMs,description,seriesId,seriesOrder);

@override
String toString() {
  return 'EpisodeDto(id: $id, title: $title, mediaUrl: $mediaUrl, type: $type, thumbnailUrl: $thumbnailUrl, durationMs: $durationMs, description: $description, seriesId: $seriesId, seriesOrder: $seriesOrder)';
}


}

/// @nodoc
abstract mixin class _$EpisodeDtoCopyWith<$Res> implements $EpisodeDtoCopyWith<$Res> {
  factory _$EpisodeDtoCopyWith(_EpisodeDto value, $Res Function(_EpisodeDto) _then) = __$EpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title,@JsonKey(name: 'media_url') String mediaUrl, MediaType type,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'duration_ms') int durationMs, String? description,@JsonKey(name: 'series_id') String? seriesId,@JsonKey(name: 'series_order') int seriesOrder
});




}
/// @nodoc
class __$EpisodeDtoCopyWithImpl<$Res>
    implements _$EpisodeDtoCopyWith<$Res> {
  __$EpisodeDtoCopyWithImpl(this._self, this._then);

  final _EpisodeDto _self;
  final $Res Function(_EpisodeDto) _then;

/// Create a copy of EpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? mediaUrl = null,Object? type = null,Object? thumbnailUrl = freezed,Object? durationMs = null,Object? description = freezed,Object? seriesId = freezed,Object? seriesOrder = null,}) {
  return _then(_EpisodeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mediaUrl: null == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,seriesOrder: null == seriesOrder ? _self.seriesOrder : seriesOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
