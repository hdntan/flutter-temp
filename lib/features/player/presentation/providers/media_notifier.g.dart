// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(audioHandler)
const audioHandlerProvider = AudioHandlerProvider._();

final class AudioHandlerProvider
    extends
        $FunctionalProvider<AppAudioHandler, AppAudioHandler, AppAudioHandler>
    with $Provider<AppAudioHandler> {
  const AudioHandlerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioHandlerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioHandlerHash();

  @$internal
  @override
  $ProviderElement<AppAudioHandler> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppAudioHandler create(Ref ref) {
    return audioHandler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppAudioHandler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppAudioHandler>(value),
    );
  }
}

String _$audioHandlerHash() => r'eb3db07b4a0d9014aed08051d7b9e4765cc41c25';

@ProviderFor(mediaServiceFactory)
const mediaServiceFactoryProvider = MediaServiceFactoryProvider._();

final class MediaServiceFactoryProvider
    extends
        $FunctionalProvider<
          MediaServiceFactory,
          MediaServiceFactory,
          MediaServiceFactory
        >
    with $Provider<MediaServiceFactory> {
  const MediaServiceFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaServiceFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaServiceFactoryHash();

  @$internal
  @override
  $ProviderElement<MediaServiceFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MediaServiceFactory create(Ref ref) {
    return mediaServiceFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaServiceFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaServiceFactory>(value),
    );
  }
}

String _$mediaServiceFactoryHash() =>
    r'55af827cfccd89a290992ff48a2a0dc9428301aa';

@ProviderFor(MediaNotifier)
const mediaProvider = MediaNotifierProvider._();

final class MediaNotifierProvider
    extends $AsyncNotifierProvider<MediaNotifier, MediaState> {
  const MediaNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaNotifierHash();

  @$internal
  @override
  MediaNotifier create() => MediaNotifier();
}

String _$mediaNotifierHash() => r'c96237f2ba9dea8e93521b7562ed6d03d7affe7e';

abstract class _$MediaNotifier extends $AsyncNotifier<MediaState> {
  FutureOr<MediaState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<MediaState>, MediaState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MediaState>, MediaState>,
              AsyncValue<MediaState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
