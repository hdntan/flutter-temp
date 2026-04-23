import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/media_notifier.dart';

class VideoFullPlayer extends ConsumerStatefulWidget {
  const VideoFullPlayer({super.key});

  @override
  ConsumerState<VideoFullPlayer> createState() => _VideoFullPlayerState();
}

class _VideoFullPlayerState extends ConsumerState<VideoFullPlayer> {
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    _initChewie();
  }

  void _initChewie() {
    final videoController =
        ref.read(mediaServiceFactoryProvider).video.controller;
    if (videoController != null && videoController.value.isInitialized) {
      _chewieController = ChewieController(
        videoPlayerController: videoController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
      );
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_chewieController == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Chewie(controller: _chewieController!);
  }
}
