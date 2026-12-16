import 'package:flutter/material.dart';
import '../app.dart';
import '../localization.dart';
import '../models.dart';

/// A budget decision with no transaction or change to the real basket.
Future<void> showQuestChallenge(
    BuildContext context, GameController controller, Quest quest) async {
  final expected = controller.player!;
  final s = appStrings(context);
  final (prompt, options, correct, why) = switch (quest.id) {
    'travel_budget' => (
        s.airQuiz,
        ['RM 240', 'RM 680', 'RM 1,250'],
        0,
        s.airWhy
      ),
    'cover_quiz' => (
        s.questCoverQ,
        ['RM 40', 'RM 70', 'RM 230'],
        1,
        s.questCoverWhy
      ),
    'basket_swap' => (
        s.questSwapQ,
        ['4 kg · RM20', '5 kg · RM23', '5 kg · RM30'],
        1,
        s.questSwapWhy
      ),
    'funding' => (
        s.questStudyQ,
        [s.questStudyA, s.questStudyB],
        0,
        s.questStudyWhy
      ),
    'repayments' => (
        s.questLoanQ,
        [s.questLoanA, s.questLoanB],
        1,
        s.questLoanWhy
      ),
    _ => throw ArgumentError.value(quest.id),
  };
  int? answer;
  await showDialog<void>(
      context: context,
      builder: (dialog) => StatefulBuilder(builder: (context, refresh) {
            final passed = answer == correct;
            return AlertDialog(
                scrollable: true,
                title: AppText(quest.title),
                content: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(s.questPracticeInfo,
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 12),
                      Text(prompt),
                      const SizedBox(height: 10),
                      for (final (i, option) in options.indexed)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: OutlinedButton(
                                onPressed: passed
                                    ? null
                                    : () {
                                        refresh(() => answer = i);
                                        if (i == correct) {
                                          controller.recordQuestAction(quest.id,
                                              expected: expected);
                                        }
                                      },
                                child:
                                    Text(option, textAlign: TextAlign.center))),
                      if (answer != null)
                        Semantics(
                            liveRegion: true,
                            child: Text(passed
                                ? '${s.lessonCorrect} · $why'
                                : s.questBenefit)),
                    ]),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(dialog),
                      child: Text(s.closeCareerPopup))
                ]);
          }));
}
