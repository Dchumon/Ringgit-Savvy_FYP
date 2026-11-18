import 'package:flutter/material.dart';

import 'models.dart';

extension AppColorThemeAppearance on AppColorTheme {
  Color get swatch => switch (this) {
        AppColorTheme.yellow => const Color(0xFFFFE15A),
        AppColorTheme.green => const Color(0xFF228257),
        AppColorTheme.blue => const Color(0xFF064BA8),
        AppColorTheme.red => const Color(0xFFBA3038),
        AppColorTheme.black => const Color(0xFF242424),
      };

  ColorScheme scheme(bool dark) {
    final generated = ColorScheme.fromSeed(
      seedColor: swatch,
      brightness: dark ? Brightness.dark : Brightness.light,
    );
    if (this != AppColorTheme.black) return generated;
    return generated.copyWith(
      primary: dark ? const Color(0xFFE0E0E0) : const Color(0xFF242424),
      onPrimary: dark ? Colors.black : Colors.white,
      primaryContainer: dark ? const Color(0xFF353535) : const Color(0xFF242424),
      onPrimaryContainer: Colors.white,
      secondary: dark ? const Color(0xFFCCCCCC) : const Color(0xFF404040),
      surface: dark ? const Color(0xFF191919) : const Color(0xFFFAFAFA),
      onSurface: dark ? const Color(0xFFF0F0F0) : const Color(0xFF202020),
      onSurfaceVariant: dark ? const Color(0xFFCCCCCC) : const Color(0xFF555555),
      outlineVariant: dark ? const Color(0xFF484848) : const Color(0xFFD6D6D6),
      surfaceContainerLow: dark ? const Color(0xFF202020) : const Color(0xFFF0F0F0),
      surfaceContainerHighest: dark ? const Color(0xFF353535) : const Color(0xFFE4E4E4),
    );
  }
}
