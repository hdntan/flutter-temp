import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/enums/media_type.dart';
import '../providers/media_notifier.dart';
import 'audio_full_player.dart';
import 'video_full_player.dart';

class FullScreenPlayerPage extends ConsumerWidget {
  const FullScreenPlayerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaState = ref.watch(mediaProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: mediaState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Player error')),
        data: (state) {
          final item = state.currentItem;
          if (item == null) {
            return const Center(child: Text('No media playing'));
          }
          return state.type == MediaType.audio
              ? AudioFullPlayer(item: item, state: state)
              : const VideoFullPlayer();
        },
      ),
    );
  }
}
