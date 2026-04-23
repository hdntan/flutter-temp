import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../di/providers.dart';

part 'theme_notifier.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  @override
  ThemeMode build() {
    final saved = ref
        .watch(prefsServiceProvider)
        .whenData((p) => p.themeMode)
        .value;
    if (saved == null) return ThemeMode.system;
    return ThemeMode.values.firstWhere(
      (m) => m.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setMode(ThemeMode mode) async {
    final prefs = await ref.read(prefsServiceProvider.future);
    await prefs.setThemeMode(mode.name);
    state = mode;
  }
}
