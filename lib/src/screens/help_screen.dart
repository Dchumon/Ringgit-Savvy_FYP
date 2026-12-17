import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../widgets/common.dart';
import 'tutorial_screen.dart';
import 'glossary_screen.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const AppText('How RinggitSavvy works')),
        body: ListView(
          padding: const EdgeInsets.only(bottom: 30),
          children: [
            Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  leading: const Icon(Icons.menu_book_rounded),
                  title: Text(appStrings(context).glossaryTitle),
                  subtitle: Text(appStrings(context).glossaryIntro),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                          builder: (_) => const GlossaryScreen())),
                )),
            if (controller.player case final player?)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                child: OutlinedButton.icon(
                  onPressed: () => TutorialScreen.replay(context, player),
                  icon: const Icon(Icons.school_outlined),
                  label: Text(appStrings(context).replayTutorial),
                ),
              ),
            ...const [
              SectionTitle('Build financial resilience',
                  subtitle: 'A month-by-month Malaysian household simulation.'),
              _Rule(
                  icon: Icons.account_balance_wallet_rounded,
                  title: '1. Plan your month',
                  body:
                      'A salary offer stays fixed until a promotion or job change. Youth allowances can vary each month. Open Spending to see purchases by category.'),
              _Rule(
                  icon: Icons.storefront_rounded,
                  title: '2. Make choices',
                  body:
                      'Buy goods and services. Homes and cars can be paid in full or financed; a rental home is also available inside Homes.'),
              _Rule(
                  icon: Icons.account_balance_rounded,
                  title: 'Borrow and repay',
                  body:
                      'Open Shop → Bank Seri Makmur → Personal loans to compare Meibank, Cemerlang Bank and Harmoni Bank simulations. Game borrowing starts at 18 and depends on monthly income. One personal loan can be active at a time. The amount received increases bank balance; instalments begin next game month and appear in spending history. Under-18 players cannot borrow or finance shop purchases.'),
              _Rule(
                  icon: Icons.flag_rounded,
                  title: '3. Complete quests',
                  body:
                      'Under-18 players get allowance and price-check quests. Adults get a rotating set of household quests based on their B40, M40 or T20 tier.'),
              _Rule(
                  icon: Icons.casino_rounded,
                  title: '4. End the month',
                  body:
                      'When a scenario offers choices, compare their costs before deciding. Your choice affects your monthly result.'),
              _Rule(
                  icon: Icons.monitor_heart_rounded,
                  title: '5. Read your score',
                  body:
                      'Cover groceries, healthcare and any home utility fees each month. Utilities apply only when you own or rent a home, and depend on your current residence. The RM450 rental room starts at RM45 electricity, RM10 water and RM5 cooking gas per month, before inflation adjustments. Spending shows each essential target and your progress. Essential coverage drives your 0–100 Budget Score; staying within income, saving and quests add bonuses. Skipping all essentials gives a score of 0. Under-18 players have RM0 grocery and healthcare targets because parents or guardians cover these needs, and no utility target. Your result determines XP.'),
              _Rule(
                  icon: Icons.favorite_rounded,
                  title: 'Household Wellbeing',
                  body:
                      'Health reflects how well you cover essentials. Stress rises when you spend more than you earn or your balance turns negative. Scenario choices can also affect Health, Stress and Joy.'),
              _Rule(
                  icon: Icons.upgrade_rounded,
                  title: '6. Grow carefully',
                  body:
                      'Every 500 XP raises your level. Your starting household group stays the same. Promotion reviews take 12, 18, 24 and 36 months as you move up the career ladder.'),
              _Rule(
                  icon: Icons.warning_amber_rounded,
                  title: 'Avoid bankruptcy',
                  body:
                      'If bank balance falls below RM 0, the run ends. Prioritize essentials, keep an emergency buffer and check monthly instalments before buying.'),
            ],
            Padding(
                padding: const EdgeInsets.all(20),
                child: AppText(appStrings(context)
                    .b40SamplesPercentiles140M4041(translate(
                        context,
                        (incomeSourceText(context,
                                controller.engine.incomeData?.surveyYear))
                            .toString())))),
          ],
        ),
      );
}

class _Rule extends StatelessWidget {
  const _Rule({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    AppText(title,
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 5),
                    AppText(body)
                  ])),
            ]),
          ),
        ),
      );
}
