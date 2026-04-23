import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/media_type.dart';

part 'media_item.freezed.dart';

@freezed
abstract class MediaItem with _$MediaItem {
  const factory MediaItem({
    required String id,
    required String title,
    required String mediaUrl,
    required MediaType type,
    String? thumbnailUrl,
    Duration? duration,
    String? artist,
  }) = _MediaItem;
}
