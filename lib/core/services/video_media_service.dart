import 'dart:async';

import 'package:video_player/video_player.dart';

import '../../features/player/domain/entities/media_item.dart' as domain;
import 'media_playback_state.dart';
import 'media_service.dart';

class VideoMediaService implements MediaService {
  VideoPlayerController? _controller;
  final _stateController = StreamController<MediaPlaybackState>.broadcast();

  @override
  Future<void> play(domain.MediaItem item) async {
    await stop(); // Dispose previous
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(item.mediaUrl),
    );
    await _controller!.initialize();
    _controller!.addListener(_onControllerUpdate);
    await _controller!.play();
  }

  void _onControllerUpdate() {
    final c = _controller;
    if (c == null) return;
    _stateController.add(
      MediaPlaybackState(
        isPlaying: c.value.isPlaying,
        position: c.value.position,
        duration: c.value.duration,
        buffering: c.value.isBuffering,
      ),
    );
  }

  @override
  Future<void> pause() async => _controller?.pause();

  @override
  Future<void> seek(Duration position) async =>
      _controller?.seekTo(position);

  @override
  Future<void> stop() async {
    _controller?.removeListener(_onControllerUpdate);
    await _controller?.dispose();
    _controller = null;
    _stateController.add(const MediaPlaybackState());
  }

  VideoPlayerController? get controller => _controller;

  @override
  Stream<MediaPlaybackState> get playbackStream => _stateController.stream;

  void dispose() {
    stop();
    _stateController.close();
  }
}
