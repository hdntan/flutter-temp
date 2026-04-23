import 'package:flutter_app_template/core/enums/media_type.dart';
import 'package:flutter_app_template/features/auth/domain/entities/user.dart';
import 'package:flutter_app_template/features/home/domain/entities/author.dart';
import 'package:flutter_app_template/features/home/domain/entities/episode.dart';
import 'package:flutter_app_template/features/home/domain/entities/series.dart';
import 'package:flutter_app_template/features/profile/domain/entities/profile.dart';

const kTestUser = User(id: 'test-001', email: 'test@example.com', name: 'Test User');

const kTestProfile = Profile(
  id: 'test-001',
  email: 'test@example.com',
  displayName: 'Test User',
);

const kTestAuthor = Author(id: 'author-1', name: 'Test Author');

const kTestSeries = Series(
  id: 'series-1',
  title: 'Test Series',
  description: 'A test series',
  author: kTestAuthor,
);

const kTestEpisode = Episode(
  id: 'ep-1',
  title: 'Test Episode',
  mediaUrl: 'https://example.com/ep.mp3',
  type: MediaType.audio,
  durationMs: 120000,
  seriesId: 'series-1',
  seriesOrder: 1,
);

const kTestVideoEpisode = Episode(
  id: 'ep-2',
  title: 'Test Video Episode',
  mediaUrl: 'https://example.com/ep.mp4',
  type: MediaType.video,
  durationMs: 240000,
  seriesId: 'series-1',
  seriesOrder: 2,
);
