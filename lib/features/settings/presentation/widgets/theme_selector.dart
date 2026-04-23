import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_notifier.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(themeProvider);
    return RadioGroup<ThemeMode>(
      groupValue: current,
      onChanged: (v) {
        if (v != null) ref.read(themeProvider.notifier).setMode(v);
      },
      child: Column(
        children: ThemeMode.values
            .map((mode) => RadioListTile<ThemeMode>(
                  title: Text(
                      mode.name[0].toUpperCase() + mode.name.substring(1)),
                  value: mode,
                ))
            .toList(),
      ),
    );
  }
}
