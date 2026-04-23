import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../di/providers.dart';

part 'notifications_notifier.g.dart';

@Riverpod(keepAlive: true)
class NotificationsNotifier extends _$NotificationsNotifier {
  @override
  bool build() {
    return ref
            .watch(prefsServiceProvider)
            .whenData((p) => p.notificationsEnabled ?? true)
            .value ??
        true;
  }

  Future<void> toggle(bool enabled) async {
    if (enabled) {
      final settings =
          await FirebaseMessaging.instance.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) return;
      await FirebaseMessaging.instance.subscribeToTopic('all');
    } else {
      await FirebaseMessaging.instance.unsubscribeFromTopic('all');
      await FirebaseMessaging.instance.deleteToken();
    }
    final prefs = await ref.read(prefsServiceProvider.future);
    await prefs.setNotificationsEnabled(enabled);
    state = enabled;
  }
}
