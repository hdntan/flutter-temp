import 'package:freezed_annotation/freezed_annotation.dart';
part 'author.freezed.dart';

@freezed
abstract class Author with _$Author {
  const factory Author({
    required String id,
    required String name,
    String? avatarUrl,
  }) = _Author;
}
