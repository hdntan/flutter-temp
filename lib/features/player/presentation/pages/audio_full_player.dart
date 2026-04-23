import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/media_item.dart';
import '../../domain/entities/media_state.dart';
import '../providers/media_notifier.dart';
import '../widgets/progress_bar.dart';

class AudioFullPlayer extends ConsumerWidget {
  final MediaItem item;
  final MediaState state;

  const AudioFullPlayer({super.key, required this.item, required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(mediaProvider.notifier);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildArtwork(context),
        const SizedBox(height: 32),
        Text(
          item.title,
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        if (item.artist != null) ...[
          const SizedBox(height: 8),
          Text(item.artist!, style: Theme.of(context).textTheme.bodyLarge),
        ],
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: PlayerProgressBar(
            position: state.position,
            duration: state.duration,
            onSeek: notifier.seek,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              iconSize: 48,
              icon: const Icon(Icons.replay_10),
              onPressed: () =>
                  notifier.seek(state.position - const Duration(seconds: 10)),
            ),
            const SizedBox(width: 16),
            IconButton(
              iconSize: 64,
              icon: Icon(
                state.isPlaying
                    ? Icons.pause_circle_filled
                    : Icons.play_circle_filled,
              ),
              onPressed: () =>
                  state.isPlaying ? notifier.pause() : notifier.resume(),
            ),
            const SizedBox(width: 16),
            IconButton(
              iconSize: 48,
              icon: const Icon(Icons.forward_10),
              onPressed: () =>
                  notifier.seek(state.position + const Duration(seconds: 10)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildArtwork(BuildContext context) {
    if (item.thumbnailUrl != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(
          imageUrl: item.thumbnailUrl!,
          width: 240,
          height: 240,
          fit: BoxFit.cover,
        ),
      );
    }
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.music_note, size: 80, color: Colors.white),
    );
  }
}
