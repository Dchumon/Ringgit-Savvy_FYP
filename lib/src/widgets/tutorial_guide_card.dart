import 'package:flutter/material.dart';

import '../localization.dart';

class TutorialGuideCard extends StatelessWidget {
  const TutorialGuideCard({
    super.key,
    required this.step,
    required this.stepCount,
    required this.title,
    required this.instruction,
    required this.onExit,
    this.feedback,
    this.onBack,
    this.onNext,
    this.tabLabel,
    this.onOpenTab,
  });

  final int step;
  final int stepCount;
  final String title;
  final String instruction;
  final ({String label, String? value, bool isAmount})? feedback;
  final VoidCallback onExit;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final String? tabLabel;
  final VoidCallback? onOpenTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final strings = appStrings(context);
    final stepText = strings.practiceStepProgress('$step', '$stepCount');

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 640 &&
                  MediaQuery.textScalerOf(context).scale(16) <= 22;
              final instructions = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: (wide
                              ? theme.textTheme.headlineSmall
                              : theme.textTheme.titleLarge)
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(instruction,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: colors.onSurfaceVariant)),
                ],
              );
              final panel = feedback;
              final feedbackBox = panel == null
                  ? null
                  : Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(panel.label,
                              style: theme.textTheme.labelLarge
                                  ?.copyWith(color: colors.onPrimaryContainer)),
                          if (panel.value case final value?)
                            Text(value,
                                style: (panel.isAmount
                                        ? theme.textTheme.titleLarge
                                        : theme.textTheme.bodyMedium)
                                    ?.copyWith(
                                        color: colors.onPrimaryContainer,
                                        fontWeight: FontWeight.w800)),
                        ],
                      ),
                    );

              return Card(
                margin: EdgeInsets.zero,
                color: colors.surface,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding:
                      EdgeInsets.fromLTRB(wide ? 20 : 14, 6, wide ? 20 : 14, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7),
                              child: Icon(Icons.calendar_month_outlined,
                                  size: 18, color: colors.onPrimaryContainer),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(strings.practiceMonth,
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800)),
                          ),
                          TextButton(
                            onPressed: onExit,
                            child: Text(strings.exitTutorial),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(stepText, style: theme.textTheme.labelMedium),
                            ExcludeSemantics(
                              child: SizedBox(
                                width: wide ? 174 : 105,
                                child: Row(
                                  spacing: 4,
                                  children: [
                                    for (var index = 0;
                                        index < stepCount;
                                        index++)
                                      Expanded(
                                        child: Container(
                                          height: 5,
                                          decoration: BoxDecoration(
                                            color: index < step
                                                ? colors.primary
                                                : colors
                                                    .surfaceContainerHighest,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (wide && feedbackBox != null)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(flex: 3, child: instructions),
                            const SizedBox(width: 24),
                            Expanded(flex: 2, child: feedbackBox),
                          ],
                        )
                      else ...[
                        instructions,
                        if (feedbackBox != null) ...[
                          const SizedBox(height: 9),
                          feedbackBox,
                        ],
                      ],
                      if (onBack != null || onOpenTab != null || onNext != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: OverflowBar(
                            alignment: MainAxisAlignment.spaceBetween,
                            overflowAlignment: OverflowBarAlignment.end,
                            spacing: 8,
                            children: [
                              Wrap(
                                spacing: 4,
                                children: [
                                  if (onBack != null)
                                    TextButton(
                                      onPressed: onBack,
                                      child: Text(strings.setupBack),
                                    ),
                                  if (tabLabel case final label?)
                                    TextButton(
                                      onPressed: onOpenTab,
                                      child:
                                          Text(strings.practiceGoToTab(label)),
                                    ),
                                ],
                              ),
                              if (onNext != null)
                                FilledButton.icon(
                                  onPressed: onNext,
                                  iconAlignment: IconAlignment.end,
                                  icon: const Icon(Icons.arrow_forward_rounded,
                                      size: 18),
                                  label: Text(strings.nextTutorialStep),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
