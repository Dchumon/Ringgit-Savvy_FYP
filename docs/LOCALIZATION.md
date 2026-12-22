# English and Bahasa Melayu

[Project overview](../README.md) · [Testing](TESTING.md)

Players can switch languages using the translate icon at sign-in or during household setup, or in **Settings** during play. The device remembers the selection for guest and signed-in sessions. Saved category identifiers stay stable across language changes. Unrecognised authentication provider messages retain their original wording.

## Change a translation

1. Edit the matching keys in [app_en.arb](../lib/l10n/app_en.arb) and [app_ms.arb](../lib/l10n/app_ms.arb). Declare typed placeholders in the English entry's metadata. Keep the parameter names consistent in both languages.
2. Use a generated accessor such as `Text(appStrings(context).householdName)` or `appStrings(context).welcome(player.name)` in a widget. [l10n.yaml](../l10n.yaml) controls generation and ICU escaping.
3. With Flutter, Node.js and PowerShell available, run these commands from the repository root.

```powershell
./tools/update_localizations.ps1
flutter test test/localization_test.dart
```

The [update script](../tools/update_localizations.ps1) runs `flutter gen-l10n`, refreshes the [compatibility lookup](../tools/generate_localization_bridge.cjs) and checks [translation coverage](../tools/localization_inventory.cjs). Review [untranslated_messages.json](../untranslated_messages.json) for missing translations. Maintain the ARB sources and regenerate [generated files](../lib/l10n/generated/) together.

## Existing saves and labels

[AppText and translate](../lib/src/localization.dart) look up exact labels, including older English values stored for items, quests and events. Use generated functions with explicit arguments for new sentences that include values. Both languages ship with the game. Translators supply and review new wording during development.
