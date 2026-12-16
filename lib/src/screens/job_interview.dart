import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'career_picker.dart';

Future<int?> showJobInterview(
        BuildContext context, PlayerState player, CareerPath career) =>
    showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _JobInterview(player: player, career: career),
    );

class _JobInterview extends StatefulWidget {
  const _JobInterview({required this.player, required this.career});

  final PlayerState player;
  final CareerPath career;

  @override
  State<_JobInterview> createState() => _JobInterviewState();
}

class _JobInterviewState extends State<_JobInterview> {
  int correctAnswers = 0;
  bool submitted = false;
  late final answerOrders = List.generate(
      Employment.interviewQuestionCount, (_) => [0, 1, 2]..shuffle());

  void _answer(int option) {
    if (submitted) return;
    final count = correctAnswers + (option == 0 ? 1 : 0);
    if (option != 0 || count == Employment.interviewQuestionCount) {
      submitted = true;
      Navigator.pop(context, count);
    } else {
      setState(() => correctAnswers = count);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final questions = _questions(strings, widget.career);
    final (prompt, answers) = questions[correctAnswers];
    return AlertDialog(
      icon: const Icon(Icons.work_outline_rounded),
      title: Text(strings.jobInterview),
      scrollable: true,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(widget.career.occupationForLevel(widget.player.levelFor(widget.career))),
          const SizedBox(height: 8),
          Text(strings.interviewQuestionProgress(correctAnswers + 1)),
          Text(strings.interviewHiringChance(widget.player.interviewChance(widget.career,correctAnswers))),
          const SizedBox(height: 8),
          if(widget.player.qualificationBonus(widget.career)>0)
            CareerBonusLine(player:widget.player,path:widget.career),
          Text(strings.interviewRules),
          const Divider(height: 24),
          Text(prompt, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          for (final option in answerOrders[correctAnswers])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                key: ValueKey('interview-answer-$option'),
                onPressed: () => _answer(option),
                child: Text(answers[option]),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.cancel),
        ),
      ],
    );
  }
}

// The first answer in each list is correct. The dialog shuffles display order.
List<(String, List<String>)> _questions(
        AppLocalizations strings, CareerPath career) =>
    switch (career) {
      CareerPath.service => [
          (
            strings.interviewServiceStock,
            [
              strings.interviewCheckStock,
              strings.interviewPromiseItem,
              strings.interviewEndConversation,
            ]
          ),
          (
            strings.interviewServiceAllergy,
            [
              strings.interviewVerifyIngredients,
              strings.interviewGuessIngredients,
              strings.interviewRecommendPopular,
            ]
          ),
        ],
      CareerPath.technical => [
          (
            strings.interviewTechnicalLabels,
            [
              strings.interviewCheckShipment,
              strings.interviewSendShipment,
              strings.interviewSwapLabels,
            ]
          ),
          (
            strings.interviewTechnicalTracking,
            [
              strings.interviewCompareRecords,
              strings.interviewClearRecords,
              strings.interviewCloseIssue,
            ]
          ),
        ],
      CareerPath.business => [
          (
            strings.interviewBusinessPrivacy,
            [
              strings.interviewVerifyIdentity,
              strings.interviewShareDetails,
              strings.interviewConfirmName,
            ]
          ),
          (
            strings.interviewBusinessInvoice,
            [
              strings.interviewCheckInvoice,
              strings.interviewPayInvoice,
              strings.interviewDeleteInvoice,
            ]
          ),
        ],
    };
