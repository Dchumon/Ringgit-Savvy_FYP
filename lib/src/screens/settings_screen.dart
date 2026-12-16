import 'package:flutter/material.dart';

import '../app.dart';
import '../widgets/avatar_picker.dart';
import '../avatar_mood.dart';
import '../widgets/mood_portrait.dart';
import '../color_theme.dart';
import '../localization.dart';
import '../models.dart' show AppColorTheme;
import '../services/repository.dart';
import '../widgets/common.dart';
import 'tutorial_screen.dart';
import 'release_notes.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key, required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: appStrings(context).gameSettings,
        icon: const Icon(Icons.settings_outlined),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SettingsScreen(controller: controller),
          ),
        ),
      );
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final strings = appStrings(context);
          final player = controller.player;
          final busy = controller.switchingHousehold;
          return PopScope(
            canPop: !busy,
            child: Scaffold(
              appBar: AppBar(title: Text(strings.gameSettings)),
              body: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  if (player != null) Card(child: ListTile(
                    leading: MoodPortrait(id: player.avatarId, mood: AvatarMood.fromWellbeing(player.wellbeing), size: 48),
                    title: Text(appStrings(context).avatarEdit),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: busy ? null : () => editAvatar(context, controller),
                  )),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.translate_rounded),
                      title: Text(strings.language),
                      subtitle: DropdownButton<String>(
                        isExpanded: true,
                        value: controller.languageCode,
                        items: [
                          DropdownMenuItem(value: 'en', child: Text(strings.englishLanguage)),
                          DropdownMenuItem(
                              value: 'ms', child: Text(strings.malayLanguage)),
                        ],
                        onChanged: busy
                            ? null
                            : (value) {
                                if (value != null) {
                                  controller.setLanguage(value);
                                }
                              },
                      ),
                    ),
                  ),
                  if (player != null)
                    Card(
                      child: Column(
                        children: [

                          ListTile(
                            leading: const Icon(Icons.palette_outlined),
                            title: Text(strings.gameAppearance),
                            subtitle: DropdownButton<AppColorTheme>(
                              isExpanded: true,
                              value: player.colorTheme,
                              items: [
                                for (final palette in AppColorTheme.values)
                                  DropdownMenuItem(
                                    value: palette,
                                    child: Row(children: [
                                      CircleAvatar(
                                          radius: 8,
                                          backgroundColor: palette.swatch),
                                      const SizedBox(width: 10),
                                      Flexible(child: AppText(palette.label)),
                                    ]),
                                  ),
                              ],
                              onChanged: busy
                                  ? null
                                  : (value) {
                                      if (value != null) {
                                        controller.setColorTheme(value);
                                      }
                                    },
                            ),
                          ),
                          SwitchListTile(
                            secondary: const Icon(Icons.dark_mode_outlined),
                            title: Text(strings.darkMode),
                            value: player.themeDark,
                            onChanged: busy ? null : controller.setTheme,
                          ),
                        ],
                      ),
                    ),
                  if (player != null)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.school_outlined),
                        title: Text(strings.replayTutorial),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: busy
                            ? null
                            : () => TutorialScreen.replay(context, player),
                      ),
                    ),
                  Card(child: ListTile(
                    leading: const Icon(Icons.campaign_outlined),
                    title: Text(strings.releaseTitle),
                    subtitle: Text('${strings.releaseVersion} $releaseVersion'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: busy ? null : () => openReleaseNotes(context),
                  )),
                  if (controller.canUseHouseholdProfiles)
                    Card(
                      child: HouseholdSwitchTile(
                        controller: controller,
                        onSwitched: () => Navigator.pop(context),
                      ),
                    ),
                  if (controller.canRetrySave || controller.saveConflict)
                    ListTile(
                      title: AppText(controller.saveError ?? controller.historyError ?? controller.cloudSaveStatus),
                      subtitle: controller.saveConflict
                          ? null
                          : Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                                onPressed: controller.saving || busy
                                    ? null
                                    : controller.retryCloudSave,
                                child: const AppText('Retry cloud save'),
                              ),
                            ),
                    ),
                  if (player != null) ...[
                    const SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        enabled: !busy && !controller.saving,
                        leading: const Icon(Icons.restart_alt_rounded),
                        title: Text(strings.resetProgress),
                        textColor: Theme.of(context).colorScheme.error,
                        iconColor: Theme.of(context).colorScheme.error,
                        onTap: () => _reset(context),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );

  Future<void> _reset(BuildContext context) async {
    final strings = appStrings(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.restart_alt_rounded),
        title: Text(strings.resetProgress2),
        content: controller.guestMode
            ? const AppText(
                'Return to household setup and start again. Your current household progress will be lost.')
            : Text(strings.householdResetDetails),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.resetProgress),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    Navigator.pop(context);
    await controller.restart();
  }
}

class HouseholdSwitchTile extends StatelessWidget {
  const HouseholdSwitchTile({
    super.key,
    required this.controller,
    this.onSwitched,
    this.enabled = true,
  });

  final GameController controller;
  final VoidCallback? onSwitched;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final first = controller.householdSlot == HouseholdSlot.primary;
    final busy = controller.switchingHousehold;
    return ListTile(
      enabled: enabled && !busy && !controller.saving && !controller.loanSaving,
      leading: const Icon(Icons.swap_horiz_rounded),
      title: Text(
          first ? strings.openSecondHousehold : strings.openFirstHousehold),
      subtitle: Text(strings.householdSwitchDetails),
      trailing: busy
          ? const SizedBox.square(
              dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
          : const Icon(Icons.chevron_right_rounded),
      onTap: () async {
        final error = await controller.switchHousehold();
        if (!context.mounted) return;
        if (error == null) {
          onSwitched?.call();
        } else {
          showMessage(context, error);
        }
      },
    );
  }
}
