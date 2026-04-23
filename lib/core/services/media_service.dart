import '../../features/player/domain/entities/media_item.dart';
import 'media_playback_state.dart';

abstract class MediaService {
  Future<void> play(MediaItem item);
  Future<void> pause();
  Future<void> stop();
  Future<void> seek(Duration position);
  Stream<MediaPlaybackState> get playbackStream;
}
