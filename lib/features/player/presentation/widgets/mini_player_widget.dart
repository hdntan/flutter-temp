import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/media_type.dart';
import '../../../../core/router/route_names.dart';
import '../providers/media_notifier.dart';
import 'audio_mini_player.dart';
import 'video_mini_player.dart';

class MiniPlayerWidget extends ConsumerWidget {
  const MiniPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaState = ref.watch(mediaProvider);
    return mediaState.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (state) {
        final item = state.currentItem;
        if (item == null) return const SizedBox.shrink();

        void onPlayPause() {
          if (state.isPlaying) {
            ref.read(mediaProvider.notifier).pause();
          } else {
            ref.read(mediaProvider.notifier).resume();
          }
        }

        void onClose() => ref.read(mediaProvider.notifier).stop();

        return GestureDetector(
          onTap: () => context.push(RouteNames.playerFull),
          child: state.type == MediaType.audio
              ? AudioMiniPlayer(
                  item: item,
                  state: state,
                  onPlayPause: onPlayPause,
                  onClose: onClose,
                )
              : VideoMiniPlayer(
                  item: item,
                  state: state,
                  controller: ref
                      .read(mediaServiceFactoryProvider)
                      .video
                      .controller,
                  onPlayPause: onPlayPause,
                  onClose: onClose,
                ),
        );
      },
    );
  }
}
