import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/notifications_notifier.dart';

class NotificationsTile extends ConsumerWidget {
  const NotificationsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(notificationsProvider);
    return SwitchListTile(
      title: const Text('Enable Notifications'),
      subtitle: const Text('Receive updates and new release alerts'),
      value: enabled,
      onChanged: (v) => ref.read(notificationsProvider.notifier).toggle(v),
    );
  }
}
