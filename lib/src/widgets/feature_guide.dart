import 'package:flutter/material.dart';
import '../localization.dart';

enum FeatureGuide { work, study, assets, loans }

/// Opt-in reminders for decisions that may come up long after practice.
class FeatureGuideButton extends StatelessWidget {
  const FeatureGuideButton(this.topic, {super.key});
  final FeatureGuide topic;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final (title, steps) = switch (topic) {
      FeatureGuide.work => (
          s.dashCareer,
          [s.guideJob, s.guideShifts, s.dashWorkHelp]
        ),
      FeatureGuide.study => (
          s.education,
          [s.guideStudy, s.guideStudyCost, s.dashStudyHelp]
        ),
      FeatureGuide.assets => (s.assets, [s.guideAsset, s.guideSale]),
      FeatureGuide.loans => (
          s.loans,
          [
            s.guideQuote,
            s.guideLoan,
            s.loanProceedsIncreaseYourBankBalanceRepayments
          ]
        ),
    };
    return IconButton(
      icon: const Icon(Icons.help_outline_rounded),
      tooltip: '${s.howToPlay} · $title',
      onPressed: () => showDialog<void>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(title),
          scrollable: true,
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            for (final (index, step) in steps.indexed)
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(radius: 14, child: Text('${index + 1}')),
                        const SizedBox(width: 10),
                        Expanded(child: Text(step)),
                      ])),
          ]),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialog),
                child: Text(s.closeCareerPopup)),
          ],
        ),
      ),
    );
  }
}
