import 'package:audio_service/audio_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/config/firebase_options_staging.dart';
import 'core/services/audio_handler.dart';
import 'features/player/presentation/providers/media_notifier.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  AppConfig.init(Flavor.staging);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptionsStaging.currentPlatform,
  );

  final audioHandler = await AudioService.init(
    builder: () => AppAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId:
          'com.example.flutter_app_template.audio',
      androidNotificationChannelName: 'Playback',
      androidNotificationOngoing: true,
      androidShowNotificationBadge: false,
    ),
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('vi')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          audioHandlerProvider.overrideWithValue(audioHandler),
        ],
        child: const App(),
      ),
    ),
  );
}
