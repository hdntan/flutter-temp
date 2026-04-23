import 'package:freezed_annotation/freezed_annotation.dart';
import 'author.dart';
part 'series.freezed.dart';

@freezed
abstract class Series with _$Series {
  const factory Series({
    required String id,
    required String title,
    String? coverUrl,
    String? description,
    Author? author,
  }) = _Series;
}
