import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../shopping_lessons.dart';
import '../widgets/common.dart';

Future<void> showShoppingLesson(
    BuildContext context, GameController controller, List<ShopItem> catalog) {
  final player = controller.player!;
  final lesson = ShoppingLesson.forPlayer(player);
  final ids = switch (lesson) {
    ShoppingLesson.unitPrice => [player.isMinor ? 'snack_pack' : 'rice'],
    ShoppingLesson.deal => [player.isMinor ? 'school_stationery' : 'eggs'],
    ShoppingLesson.needs => player.isMinor
        ? ['school_stationery', 'lunch_ingredients', 'snack_pack']
        : ['basket', 'clinic', 'museum_entry'],
    _ => <String>[],
  };
  final items = [
    for (final id in ids)
      controller.pricedItem(catalog.firstWhere((item) => item.id == id)),
  ];
  return showDialog<void>(
    context: context,
    builder: (_) => _ShoppingLessonDialog(
      lesson: lesson,
      items: items,
      onPassed: () => controller.completeShoppingLesson(player, lesson),
    ),
  );
}

class _ShoppingLessonDialog extends StatefulWidget {
  const _ShoppingLessonDialog({
    required this.lesson,
    required this.items,
    required this.onPassed,
  });

  final ShoppingLesson lesson;
  final List<ShopItem> items;
  final VoidCallback onPassed;

  @override
  State<_ShoppingLessonDialog> createState() => _ShoppingLessonDialogState();
}

class _ShoppingLessonDialogState extends State<_ShoppingLessonDialog> {
  int? answer;
  final basket = <int>{};
  bool? passed;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final theme = Theme.of(context);
    final lesson = widget.lesson;
    final (
      String prompt,
      String explanation,
      bool correct,
      bool hasAnswer,
      List<Widget> choices
    ) = switch (lesson) {
      ShoppingLesson.unitPrice => _comparison(context, unitPrice: true),
      ShoppingLesson.deal => _comparison(context, unitPrice: false),
      ShoppingLesson.needs => _practiceBasket(context),
      _ => _moneyQuestion(context),
    };

    return AlertDialog(
      icon: const Icon(Icons.school_outlined),
      title: AppText(lesson.title),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(prompt),
          const SizedBox(height: 12),
          ...choices,
          if (passed case final result?) ...[
            const SizedBox(height: 12),
            Card(
              margin: EdgeInsets.zero,
              color: theme.colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        result ? strings.lessonCorrect : strings.lessonTryAgain,
                        style: theme.textTheme.titleSmall),
                    const SizedBox(height: 4),
                    Text(explanation),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.closeCareerPopup),
        ),
        if (passed != true)
          FilledButton(
            onPressed: !hasAnswer
                ? null
                : () {
                    setState(() => passed = correct);
                    if (correct) widget.onPassed();
                  },
            child: Text(strings.lessonCheck),
          ),
      ],
    );
  }

  (String, String, bool, bool, List<Widget>) _moneyQuestion(
      BuildContext context) {
    final (prompt, options, correct, feedback) = switch (widget.lesson) {
      ShoppingLesson.headphones => (
          'You need RM150 for headphones in three months. How much should you save each month?',
          ['RM 30', 'RM 50'],
          1,
          'Three deposits of RM50 reach RM150.'
        ),
      ShoppingLesson.repair => (
          'A RM90 repair and a RM360 replacement both keep your phone working for a year. Which costs less?',
          ['RM 90', 'RM 360'],
          0,
          'Repairing saves RM270 for the same year of use.'
        ),
      ShoppingLesson.trip => (
          'You have RM80 left. A school trip costs RM35 and lunch costs RM25. How much can you still spend?',
          ['RM 45', 'RM 20'],
          1,
          'Reserve both costs first. RM80 minus RM60 leaves RM20.'
        ),
      ShoppingLesson.weekly => (
          'From RM100, save RM20 first. What weekly limit will last four weeks?',
          ['RM 20', 'RM 25'],
          0,
          'Divide the remaining RM80 by four to get RM20 per week.'
        ),
      ShoppingLesson.goal => (
          'A school bag costs RM60. You have RM15 and three months to save. How much each month?',
          ['RM 10', 'RM 15'],
          1,
          'Save RM15 for three months to cover the remaining RM45.'
        ),
      ShoppingLesson.annual => (
          'A RM360 bill is due in six months. How much should you set aside each month?',
          ['RM 30', 'RM 60'],
          1,
          'Six monthly savings of RM60 cover the full RM360 bill.'
        ),
      ShoppingLesson.allowance => (
          'You have RM25 for five school days. Which daily limit lasts all week?',
          ['RM 5', 'RM 10'],
          0,
          'RM5 per day covers all five lunches.'
        ),
      _ => (
          'Two loans cover the same purchase. Which costs less in total?',
          ['RM 60 × 12', 'RM 45 × 18'],
          0,
          'The totals are RM720 and RM810. The smaller instalment costs RM90 more overall.'
        ),
    };
    return (
      translate(context, prompt),
      translate(context, feedback),
      answer == correct,
      answer != null,
      [
        for (var i = 0; i < options.length; i++)
          ChoiceChip(
              label: Text(options[i]),
              selected: answer == i,
              onSelected: passed == true
                  ? null
                  : (_) => setState(() {
                        answer = i;
                        passed = null;
                      }))
      ],
    );
  }

  (String, String, bool, bool, List<Widget>) _comparison(BuildContext context,
      {required bool unitPrice}) {
    final strings = appStrings(context);
    final item = widget.items.single;
    final count = unitPrice ? 3 : 2;
    final bundleCents = (item.price * (unitPrice ? 250 : 175)).round();
    final bundle = bundleCents / 100;
    final correct = answer == (unitPrice ? 1 : 0);
    final labels = [
      strings.lessonSingle(ringgit(item.price)),
      strings.lessonBundle(count.toString(), ringgit(bundle)),
    ];
    return (
      unitPrice
          ? strings.lessonUnitQuestion(translate(context, item.name))
          : strings.lessonDealQuestion(translate(context, item.name)),
      unitPrice
          ? strings.lessonUnitFeedback(
              ringgit(item.price), ringgit(bundle / count))
          : strings.lessonDealFeedback(ringgit(bundle - item.price)),
      correct,
      answer != null,
      [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (var i = 0; i < labels.length; i++)
              ChoiceChip(
                label: Text(labels[i]),
                selected: answer == i,
                onSelected: passed == true
                    ? null
                    : (_) => setState(() {
                          answer = i;
                          passed = null;
                        }),
              ),
          ],
        ),
      ],
    );
  }

  (String, String, bool, bool, List<Widget>) _practiceBasket(
      BuildContext context) {
    final strings = appStrings(context);
    final items = widget.items;
    final totalCents =
        items.fold(0, (int total, item) => total + (item.price * 100).round());
    final reserveCents = (items.last.price * 50).round();
    final spentCents = basket.fold(
        0, (int total, index) => total + (items[index].price * 100).round());
    final remainingCents = totalCents - spentCents;
    return (
      strings.lessonNeedsQuestion(
          ringgit(totalCents / 100), ringgit(reserveCents / 100)),
      strings.lessonNeedsFeedback,
      basket.containsAll([0, 1]) && remainingCents >= reserveCents,
      basket.isNotEmpty,
      [
        for (var i = 0; i < items.length; i++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: basket.contains(i),
            title: AppText(items[i].name),
            subtitle: Text(i < 2
                ? strings.lessonEssential(ringgit(items[i].price))
                : strings.lessonOptional(ringgit(items[i].price))),
            onChanged: passed == true
                ? null
                : (checked) => setState(() {
                      if (checked == true) {
                        basket.add(i);
                      } else {
                        basket.remove(i);
                      }
                      passed = null;
                    }),
          ),
        Text(strings.lessonBasketRemaining(ringgit(remainingCents / 100))),
      ],
    );
  }
}
