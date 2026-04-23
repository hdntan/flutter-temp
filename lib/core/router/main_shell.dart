import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/player/presentation/providers/media_notifier.dart';
import '../../features/player/presentation/widgets/mini_player_widget.dart';
import '../../shared/widgets/app_bottom_nav.dart';

class MainShell extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasMedia = ref.watch(
      mediaProvider.select((s) => s.value?.currentItem != null),
    );

    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: hasMedia
                ? const EdgeInsets.only(bottom: 68)
                : EdgeInsets.zero,
            child: navigationShell,
          ),
          if (hasMedia)
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: MiniPlayerWidget(),
            ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (i) => navigationShell.goBranch(
          i,
          initialLocation: i == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
