import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_notifier.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  static const _languages = [('English', 'en'), ('Tiếng Việt', 'vi')];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider);
    return InputDecorator(
      decoration: const InputDecoration(
        labelText: 'Language',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: current.languageCode,
          isDense: true,
          items: _languages
              .map((l) => DropdownMenuItem(value: l.$2, child: Text(l.$1)))
              .toList(),
          onChanged: (code) {
            if (code == null) return;
            final locale = Locale(code);
            ref.read(localeProvider.notifier).setLocale(locale);
            context.setLocale(locale);
          },
        ),
      ),
    );
  }
}
