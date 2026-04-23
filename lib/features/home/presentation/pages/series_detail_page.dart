import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/enums/media_type.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/router/route_names.dart';
import '../../domain/entities/episode.dart';
import '../../domain/entities/series.dart';
import '../providers/content_notifier.dart';
import '../widgets/episode_list_item.dart';
import '../widgets/empty_state.dart';
import '../../../../features/player/domain/entities/media_item.dart';
import '../../../../features/player/presentation/providers/media_notifier.dart';
part 'series_detail_page.g.dart';

class SeriesDetailPage extends ConsumerWidget {
  final String seriesId;

  const SeriesDetailPage({super.key, required this.seriesId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seriesAsync = ref.watch(_seriesDetailProvider(seriesId));
    final episodesAsync = ref.watch(_episodesProvider(seriesId));

    return Scaffold(
      body: seriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(
          icon: Icons.error_outline,
          title: 'Failed to load series',
          subtitle: e is AppException ? e.failure.toString() : e.toString(),
          action: TextButton(
            onPressed: () => ref.invalidate(_seriesDetailProvider(seriesId)),
            child: const Text('Retry'),
          ),
        ),
        data: (series) => _SeriesDetailContent(
          series: series,
          episodesAsync: episodesAsync,
          onEpisodeTap: (episode) {
            ref.read(mediaProvider.notifier).play(MediaItem(
                  id: episode.id,
                  title: episode.title,
                  mediaUrl: episode.mediaUrl,
                  type: episode.type,
                  thumbnailUrl: episode.thumbnailUrl,
                ));
            if (episode.type == MediaType.video) {
              context.push(RouteNames.playerFull);
            }
          },
        ),
      ),
    );
  }
}

class _SeriesDetailContent extends StatelessWidget {
  final Series series;
  final AsyncValue<List<Episode>> episodesAsync;
  final ValueChanged<Episode> onEpisodeTap;

  const _SeriesDetailContent({
    required this.series,
    required this.episodesAsync,
    required this.onEpisodeTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(series.title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            background: series.coverUrl != null
                ? Image.network(series.coverUrl!, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _coverPlaceholder(theme))
                : _coverPlaceholder(theme),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (series.author != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 16),
                      const SizedBox(width: 6),
                      Text(series.author!.name,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
                if (series.description != null)
                  Text(series.description!, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('Episodes', style: theme.textTheme.titleMedium),
          ),
        ),
        episodesAsync.when(
          loading: () => const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => const SliverFillRemaining(
            child: EmptyState(
                icon: Icons.error_outline, title: 'Failed to load episodes'),
          ),
          data: (episodes) => episodes.isEmpty
              ? const SliverFillRemaining(
                  child: EmptyState(
                      icon: Icons.headphones_outlined,
                      title: 'No episodes yet',
                      subtitle: 'Check back later'),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => EpisodeListItem(
                      episode: episodes[i],
                      onTap: () => onEpisodeTap(episodes[i]),
                    ),
                    childCount: episodes.length,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _coverPlaceholder(ThemeData theme) => Container(
        color: theme.colorScheme.surfaceContainerHighest,
        child: Icon(Icons.library_music,
            size: 64, color: theme.colorScheme.outlineVariant),
      );
}

@riverpod
Future<Series> _seriesDetail(Ref ref, String id) async {
  final result = await ref.read(getSeriesDetailUseCaseProvider).call(id);
  return result.when(ok: (s) => s, err: (f) => throw AppException(f));
}

@riverpod
Future<List<Episode>> _episodes(Ref ref, String seriesId) async {
  final result = await ref.read(getEpisodesUseCaseProvider).call(seriesId);
  return result.when(ok: (e) => e, err: (f) => throw AppException(f));
}
