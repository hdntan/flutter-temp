import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/audio_handler.dart';
import '../../../../core/services/media_service_factory.dart';
import '../../domain/entities/media_item.dart';
import '../../domain/entities/media_state.dart';

part 'media_notifier.g.dart';

// AppAudioHandler is provided by main_*.dart via ProviderScope overrides
@Riverpod(keepAlive: true)
AppAudioHandler audioHandler(Ref ref) =>
    throw UnimplementedError('Override audioHandlerProvider in main');

@Riverpod(keepAlive: true)
MediaServiceFactory mediaServiceFactory(Ref ref) {
  final handler = ref.watch(audioHandlerProvider);
  return MediaServiceFactory(handler);
}

@Riverpod(keepAlive: true)
class MediaNotifier extends _$MediaNotifier {
  StreamSubscription<dynamic>? _sub;

  @override
  Future<MediaState> build() async => MediaState.idle;

  Future<void> play(MediaItem item) async {
    await _sub?.cancel();
    final factory = ref.read(mediaServiceFactoryProvider);
    final svc = factory.forType(item.type);
    await svc.play(item);
    _sub = svc.playbackStream.listen((p) {
      state = AsyncData(
        MediaState(
          currentItem: item,
          type: item.type,
          isPlaying: p.isPlaying,
          position: p.position,
          duration: p.duration,
          buffering: p.buffering,
        ),
      );
    });
  }

  Future<void> pause() async {
    final s = state.value;
    if (s?.currentItem == null) return;
    await ref
        .read(mediaServiceFactoryProvider)
        .forType(s!.currentItem!.type)
        .pause();
  }

  Future<void> resume() async {
    final s = state.value;
    if (s?.currentItem == null) return;
    final svc = ref
        .read(mediaServiceFactoryProvider)
        .forType(s!.currentItem!.type);
    await svc.play(s.currentItem!);
  }

  Future<void> seek(Duration position) async {
    final s = state.value;
    if (s?.currentItem == null) return;
    await ref
        .read(mediaServiceFactoryProvider)
        .forType(s!.currentItem!.type)
        .seek(position);
  }

  Future<void> stop() async {
    await _sub?.cancel();
    final s = state.value;
    if (s?.currentItem != null) {
      await ref
          .read(mediaServiceFactoryProvider)
          .forType(s!.currentItem!.type)
          .stop();
    }
    state = AsyncData(MediaState.idle);
  }
}
