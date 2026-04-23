// ignore_for_file: lines_longer_than_80_chars, avoid_classes_with_only_static_members
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptionsProd {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web not supported');
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      _ => throw UnsupportedError('Unsupported platform'),
    };
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'PLACEHOLDER_API_KEY_PROD',
    appId: '1:000000000000:android:0000000000000000000002',
    messagingSenderId: '000000000002',
    projectId: 'app-template-prod',
    storageBucket: 'app-template-prod.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'PLACEHOLDER_API_KEY_PROD',
    appId: '1:000000000000:ios:0000000000000000000002',
    messagingSenderId: '000000000002',
    projectId: 'app-template-prod',
    storageBucket: 'app-template-prod.appspot.com',
    iosBundleId: 'com.example.flutterAppTemplate',
  );
}
