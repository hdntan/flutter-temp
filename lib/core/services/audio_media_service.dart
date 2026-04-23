import 'dart:async';

import 'package:audio_service/audio_service.dart';

import '../../features/player/domain/entities/media_item.dart' as domain;
import 'audio_handler.dart';
import 'media_playback_state.dart';
import 'media_service.dart';

class AudioMediaService implements MediaService {
  final AppAudioHandler _handler;
  final _stateController = StreamController<MediaPlaybackState>.broadcast();

  AudioMediaService(this._handler) {
    _handler.playbackState.listen((state) {
      _stateController.add(
        MediaPlaybackState(
          isPlaying: state.playing,
          position: state.position,
          duration: _handler.mediaItem.value?.duration ?? Duration.zero,
          buffering:
              state.processingState == AudioProcessingState.buffering,
        ),
      );
    });
  }

  @override
  Future<void> play(domain.MediaItem item) async {
    final audioItem = MediaItem(
      id: item.id,
      title: item.title,
      artist: item.artist,
      duration: item.duration,
      artUri: item.thumbnailUrl != null
          ? Uri.parse(item.thumbnailUrl!)
          : null,
      extras: {'url': item.mediaUrl},
    );
    await _handler.loadAndPlay(audioItem);
  }

  @override
  Future<void> pause() => _handler.pause();

  @override
  Future<void> stop() => _handler.stop();

  @override
  Future<void> seek(Duration position) => _handler.seek(position);

  @override
  Stream<MediaPlaybackState> get playbackStream => _stateController.stream;

  void dispose() => _stateController.close();
}
