import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/media_type.dart';
import 'media_item.dart';

part 'media_state.freezed.dart';

@freezed
abstract class MediaState with _$MediaState {
  const factory MediaState({
    MediaItem? currentItem,
    @Default(false) bool isPlaying,
    @Default(Duration.zero) Duration position,
    @Default(Duration.zero) Duration duration,
    @Default(false) bool buffering,
    MediaType? type,
  }) = _MediaState;

  static MediaState get idle => const MediaState();
}
