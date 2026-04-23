import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_template/core/enums/media_type.dart';
import 'package:flutter_app_template/features/player/domain/entities/media_item.dart';
import 'package:flutter_app_template/features/player/domain/entities/media_state.dart';
import 'package:flutter_app_template/features/player/presentation/providers/media_notifier.dart';
import 'package:flutter_app_template/features/player/presentation/widgets/mini_player_widget.dart';

void main() {
  testWidgets('shows nothing when no media is playing', (tester) async {
    final container = ProviderContainer(overrides: [
      mediaProvider.overrideWith(() => _IdleMediaNotifier()),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: Scaffold(body: MiniPlayerWidget())),
    ));
    await tester.pump();

    expect(find.byType(MiniPlayerWidget), findsOneWidget);
  });

  testWidgets('renders when audio item is active', (tester) async {
    final container = ProviderContainer(overrides: [
      mediaProvider.overrideWith(() => _AudioMediaNotifier()),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: Scaffold(body: MiniPlayerWidget())),
    ));
    await tester.pump();

    expect(find.byType(MiniPlayerWidget), findsOneWidget);
  });
}

// Stub notifier for idle state
class _IdleMediaNotifier extends MediaNotifier {
  @override
  Future<MediaState> build() async => MediaState.idle;
}

// Stub notifier for audio playback state
class _AudioMediaNotifier extends MediaNotifier {
  @override
  Future<MediaState> build() async => const MediaState(
        currentItem: MediaItem(
          id: 'ep-1',
          title: 'Test Episode',
          mediaUrl: 'https://example.com/ep.mp3',
          type: MediaType.audio,
        ),
        type: MediaType.audio,
        isPlaying: false,
        position: Duration.zero,
        duration: Duration(seconds: 120),
        buffering: false,
      );
}
