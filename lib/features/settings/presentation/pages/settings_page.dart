import 'package:flutter/material.dart';
import '../widgets/language_selector.dart';
import '../widgets/notifications_tile.dart';
import '../widgets/theme_selector.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const ThemeSelector(),
          const Divider(),
          Text('Language', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          const LanguageSelector(),
          const Divider(),
          Text('Notifications', style: Theme.of(context).textTheme.titleMedium),
          const NotificationsTile(),
          const Divider(),
          Text('About', style: Theme.of(context).textTheme.titleMedium),
          const ListTile(title: Text('Version'), trailing: Text('1.0.0')),
        ],
      ),
    );
  }
}
