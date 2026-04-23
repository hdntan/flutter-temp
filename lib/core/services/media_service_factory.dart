import '../../core/enums/media_type.dart';
import 'audio_handler.dart';
import 'audio_media_service.dart';
import 'media_service.dart';
import 'video_media_service.dart';

class MediaServiceFactory {
  final AudioMediaService _audio;
  final VideoMediaService _video;

  MediaServiceFactory(AppAudioHandler handler)
      : _audio = AudioMediaService(handler),
        _video = VideoMediaService();

  MediaService forType(MediaType type) =>
      type == MediaType.audio ? _audio : _video;

  AudioMediaService get audio => _audio;
  VideoMediaService get video => _video;
}
