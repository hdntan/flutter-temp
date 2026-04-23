// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prefs_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(prefsService)
const prefsServiceProvider = PrefsServiceProvider._();

final class PrefsServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<PrefsService>,
          PrefsService,
          FutureOr<PrefsService>
        >
    with $FutureModifier<PrefsService>, $FutureProvider<PrefsService> {
  const PrefsServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefsServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefsServiceHash();

  @$internal
  @override
  $FutureProviderElement<PrefsService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PrefsService> create(Ref ref) {
    return prefsService(ref);
  }
}

String _$prefsServiceHash() => r'5c0ff754ae4f073d220eb4284afd3fcc2c0aea7d';
