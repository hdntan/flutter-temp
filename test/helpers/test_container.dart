import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

ProviderContainer createContainer({
  List<dynamic> overrides = const [],
  ProviderContainer? parent,
}) {
  final container = ProviderContainer(
    parent: parent,
    overrides: overrides.cast(),
  );
  addTearDown(container.dispose);
  return container;
}
