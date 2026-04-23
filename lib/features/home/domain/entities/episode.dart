import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/enums/media_type.dart';
part 'episode.freezed.dart';

@freezed
abstract class Episode with _$Episode {
  const factory Episode({
    required String id,
    required String title,
    required String mediaUrl,
    required MediaType type,
    String? thumbnailUrl,
    @Default(0) int durationMs,
    String? description,
    String? seriesId,
    @Default(0) int seriesOrder,
  }) = _Episode;
}
