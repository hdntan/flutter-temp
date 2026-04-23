import '../../../../core/enums/media_type.dart';
import '../models/episode_dto.dart';
import '../models/series_dto.dart';

// Mock datasource for dev flavor — hardcoded sample content
class MockContentDataSource {
  static final _authors = [
    const AuthorDto(id: 'author-1', name: 'Alice Johnson', avatarUrl: null),
    const AuthorDto(id: 'author-2', name: 'Bob Smith', avatarUrl: null),
  ];

  static final _series = [
    SeriesDto(
      id: 'series-1',
      title: 'Flutter Fundamentals',
      coverUrl: null,
      description: 'A beginner-friendly audio course on Flutter development.',
      author: _authors[0],
    ),
    SeriesDto(
      id: 'series-2',
      title: 'Advanced Dart Patterns',
      coverUrl: null,
      description: 'Video series covering advanced Dart language features.',
      author: _authors[1],
    ),
    SeriesDto(
      id: 'series-3',
      title: 'Clean Architecture in Flutter',
      coverUrl: null,
      description: 'Building scalable apps with clean architecture.',
      author: _authors[0],
    ),
  ];

  static final _episodes = {
    'series-1': [
      const EpisodeDto(
        id: 'ep-1-1',
        title: 'Introduction to Flutter',
        mediaUrl: 'https://example.com/audio/intro-flutter.mp3',
        type: MediaType.audio,
        durationMs: 1800000,
        description: 'Overview of the Flutter framework.',
        seriesId: 'series-1',
        seriesOrder: 1,
      ),
      const EpisodeDto(
        id: 'ep-1-2',
        title: 'Widgets and Layouts',
        mediaUrl: 'https://example.com/audio/widgets-layouts.mp3',
        type: MediaType.audio,
        durationMs: 2400000,
        description: 'Understanding Flutter widget tree and layouts.',
        seriesId: 'series-1',
        seriesOrder: 2,
      ),
      const EpisodeDto(
        id: 'ep-1-3',
        title: 'State Management Basics',
        mediaUrl: 'https://example.com/audio/state-basics.mp3',
        type: MediaType.audio,
        durationMs: 2100000,
        description: 'Introduction to state management in Flutter.',
        seriesId: 'series-1',
        seriesOrder: 3,
      ),
    ],
    'series-2': [
      const EpisodeDto(
        id: 'ep-2-1',
        title: 'Dart Generics Deep Dive',
        mediaUrl: 'https://example.com/video/dart-generics.mp4',
        type: MediaType.video,
        thumbnailUrl: null,
        durationMs: 3600000,
        description: 'Advanced usage of generics in Dart.',
        seriesId: 'series-2',
        seriesOrder: 1,
      ),
      const EpisodeDto(
        id: 'ep-2-2',
        title: 'Async Programming Patterns',
        mediaUrl: 'https://example.com/video/async-patterns.mp4',
        type: MediaType.video,
        durationMs: 2700000,
        description: 'Futures, streams, and isolates in Dart.',
        seriesId: 'series-2',
        seriesOrder: 2,
      ),
    ],
    'series-3': [
      const EpisodeDto(
        id: 'ep-3-1',
        title: 'Domain Layer Design',
        mediaUrl: 'https://example.com/video/domain-layer.mp4',
        type: MediaType.video,
        durationMs: 3000000,
        description: 'Building the domain layer with use cases and entities.',
        seriesId: 'series-3',
        seriesOrder: 1,
      ),
      const EpisodeDto(
        id: 'ep-3-2',
        title: 'Repository Pattern',
        mediaUrl: 'https://example.com/audio/repository-pattern.mp3',
        type: MediaType.audio,
        durationMs: 2400000,
        description: 'Implementing the repository abstraction pattern.',
        seriesId: 'series-3',
        seriesOrder: 2,
      ),
    ],
  };

  Future<List<SeriesDto>> getSeries() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _series;
  }

  Future<SeriesDto> getSeriesDetail(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _series.firstWhere((s) => s.id == id,
        orElse: () => throw Exception('Series not found: $id'));
  }

  Future<List<EpisodeDto>> getEpisodes(String seriesId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _episodes[seriesId] ?? [];
  }

  Future<List<EpisodeDto>> searchEpisodes(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final q = query.toLowerCase();
    return _episodes.values
        .expand((e) => e)
        .where((e) =>
            e.title.toLowerCase().contains(q) ||
            (e.description?.toLowerCase().contains(q) ?? false))
        .toList();
  }
}
