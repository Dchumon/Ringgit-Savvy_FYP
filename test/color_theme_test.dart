import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/color_theme.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

void main() {
  test('color choice survives saves and independent brightness changes', () {
    final player = GameEngine().createPlayer('Theme test', 30, HouseholdTier.B40);
    expect(player.colorTheme, AppColorTheme.green);
    for (final theme in AppColorTheme.values) {
      final selected = player.copyWith(colorTheme: theme, themeDark: true);
      final restored = PlayerState.fromJson(selected.toJson());
      expect(restored.colorTheme, theme);
      expect(restored.themeDark, isTrue);
      expect(restored.copyWith(themeDark: false).colorTheme, theme);
      expect(restored.copyWith(bankBalance: 123).colorTheme, theme);
    }
    final legacy = player.toJson()..remove('colorTheme');
    expect(PlayerState.fromJson(legacy).colorTheme, AppColorTheme.green);
    legacy['colorTheme'] = 'unknown';
    expect(PlayerState.fromJson(legacy).colorTheme, AppColorTheme.green);
  });

  test('alternate palettes keep readable text in light and dark mode', () {
    double contrast(Color a, Color b) {
      final first = a.computeLuminance();
      final second = b.computeLuminance();
      return first > second ? (first + .05) / (second + .05) : (second + .05) / (first + .05);
    }

    for (final theme in AppColorTheme.values) {
      for (final dark in [
        false,
        true
      ]) {
        final scheme = theme.scheme(dark);
        expect(contrast(scheme.primary, scheme.onPrimary), greaterThanOrEqualTo(4.5));
        expect(contrast(scheme.primaryContainer, scheme.onPrimaryContainer), greaterThanOrEqualTo(4.5));
        expect(contrast(scheme.surface, scheme.onSurface), greaterThanOrEqualTo(4.5));
      }
    }
  });
}
