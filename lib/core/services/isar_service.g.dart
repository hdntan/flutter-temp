// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(isarService)
const isarServiceProvider = IsarServiceProvider._();

final class IsarServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<IsarService>,
          IsarService,
          FutureOr<IsarService>
        >
    with $FutureModifier<IsarService>, $FutureProvider<IsarService> {
  const IsarServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isarServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isarServiceHash();

  @$internal
  @override
  $FutureProviderElement<IsarService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IsarService> create(Ref ref) {
    return isarService(ref);
  }
}

String _$isarServiceHash() => r'522a02e985331c4f46f1e25dbb6fb2bd0c4904b0';
