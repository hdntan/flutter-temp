import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../domain/entities/media_item.dart';
import '../../domain/entities/media_state.dart';

class VideoMiniPlayer extends StatelessWidget {
  final MediaItem item;
  final MediaState state;
  final VideoPlayerController? controller;
  final VoidCallback onPlayPause;
  final VoidCallback onClose;

  const VideoMiniPlayer({
    super.key,
    required this.item,
    required this.state,
    this.controller,
    required this.onPlayPause,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 68,
            child: controller != null && controller!.value.isInitialized
                ? VideoPlayer(controller!)
                : Container(
                    color: Colors.grey[900],
                    child: const Icon(Icons.video_library, color: Colors.white),
                  ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              item.title,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(color: Colors.white),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(
              state.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
            ),
            onPressed: onPlayPause,
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
