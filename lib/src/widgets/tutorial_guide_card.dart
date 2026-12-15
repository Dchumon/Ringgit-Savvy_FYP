import 'package:flutter/material.dart';
import '../localization.dart';
import '../avatar_mood.dart';
import '../models.dart';
import 'mood_portrait.dart';

class TutorialGuideCard extends StatelessWidget {
  const TutorialGuideCard(
      {super.key,
      required this.step,
      required this.stepCount,
      required this.title,
      required this.instruction,
      required this.feedback,
      required this.onExit,
      required this.onShow,
      required this.avatarId,
      required this.wellbeing,
      this.onBack,
      this.onSkip,
      this.tabLabel});
  final int step, stepCount;
  final HouseholdWellbeing wellbeing;
  final String title, instruction, feedback, avatarId;
  final VoidCallback onExit, onShow;
  final VoidCallback? onBack, onSkip;
  final String? tabLabel;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final s = appStrings(context);
    return Center(
        child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: Card(
                margin: const EdgeInsets.fromLTRB(12, 4, 12, 6),
                color: c.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                    side: BorderSide(color: c.primary.withValues(alpha: .36)),
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: LayoutBuilder(builder: (context, box) {
                      final wide = box.maxWidth >= 720;
                      final copy = Semantics(
                          liveRegion: true,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(title,
                                    style: t.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w900)),
                                Text(instruction,
                                    style: t.textTheme.bodyMedium),
                              ]));
                      final note = Text(feedback,
                          style: t.textTheme.labelLarge?.copyWith(
                              color: c.primary, fontWeight: FontWeight.w800));
                      return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(children: [
                              Tooltip(
                                  message: s.coachHint,
                                  child: MoodPortrait(
                                      id: avatarId,
                                      mood: AvatarMood.fromWellbeing(wellbeing),
                                      size: 36)),
                              const SizedBox(width: 8),
                              Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Text(
                                        wide
                                            ? '${s.practiceMonth} · ${s.practiceStepProgress("$step", "$stepCount")}'
                                            : s.practiceStepProgress(
                                                '$step', '$stepCount'),
                                        style: t.textTheme.labelLarge),
                                    const SizedBox(height: 3),
                                    LinearProgressIndicator(
                                        value: step / stepCount,
                                        minHeight: 5,
                                        borderRadius: BorderRadius.circular(8))
                                  ])),
                              TextButton(
                                  onPressed: onExit,
                                  child: Text(s.exitTutorial)),
                            ]),
                            AnimatedSwitcher(
                                duration:
                                    MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 180),
                                child: Row(key: ValueKey(step), children: [
                                  if (wide) ...[
                                    Expanded(flex: 3, child: copy),
                                    const SizedBox(width: 24),
                                    Expanded(flex: 2, child: note)
                                  ] else
                                    Expanded(
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                          copy,
                                          const SizedBox(height: 4),
                                          note
                                        ]))
                                ])),
                            Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  if (onBack != null)
                                    TextButton(
                                        onPressed: onBack,
                                        child: Text(s.setupBack)),
                                  if (onSkip != null)
                                    TextButton(
                                        onPressed: onSkip,
                                        child: Text(s.coachSkip)),
                                  FilledButton.tonal(
                                      onPressed: onShow,
                                      child: Text(tabLabel == null
                                          ? s.coachShow
                                          : s.practiceGoToTab(tabLabel!))),
                                ]),
                          ]);
                    })))));
  }
}
