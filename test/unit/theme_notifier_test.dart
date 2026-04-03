import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/core/theme/theme_notifier.dart';

void main() {
  group('ThemeNotifier Test', () {
    test('initial theme should be light', () {
      final notifier = ThemeNotifier();

      expect(notifier.themeMode, ThemeMode.light);
      expect(notifier.isDarkMode, false);
    });

    test('toggleTheme should change theme mode', () {
      final notifier = ThemeNotifier();

      notifier.toggleTheme();

      expect(notifier.themeMode, ThemeMode.dark);
      expect(notifier.isDarkMode, true);

      notifier.toggleTheme();

      expect(notifier.themeMode, ThemeMode.light);
      expect(notifier.isDarkMode, false);
    });
  });
}