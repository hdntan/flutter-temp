import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../di/providers.dart';

part 'locale_notifier.g.dart';

@Riverpod(keepAlive: true)
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() {
    final saved =
        ref.watch(prefsServiceProvider).whenData((p) => p.locale).value;
    if (saved != null) return Locale(saved);
    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await ref.read(prefsServiceProvider.future);
    await prefs.setLocale(locale.languageCode);
    state = locale;
  }
}
