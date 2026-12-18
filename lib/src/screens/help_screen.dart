import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../widgets/avatar_picker.dart';
import 'glossary_screen.dart';
import 'tutorial_screen.dart';

typedef _Topic = (IconData, MaterialColor, String, String);

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final player = controller.player;
    final theme = Theme.of(context);
    final steps = <_Topic>[
      (
        Icons.account_balance_wallet_rounded,
        Colors.teal,
        s.centrePlan,
        s.centrePlanTip
      ),
      (Icons.storefront_rounded, Colors.blue, s.centreBuy, s.centreBuyTip),
      (Icons.flag_rounded, Colors.orange, s.centreQuest, s.centreQuestTip),
      (
        Icons.calendar_month_rounded,
        Colors.indigo,
        s.centreEnd,
        s.centreEndTip
      ),
      (Icons.insights_rounded, Colors.purple, s.centreScore, s.centreScoreTip),
      (
        Icons.workspace_premium_rounded,
        Colors.pink,
        s.centreGrow,
        s.centreGrowTip
      ),
    ];
    final features = <_Topic>[
      (
        Icons.account_balance_rounded,
        Colors.teal,
        s.centreBank,
        s.centreBankTip
      ),
      (Icons.school_rounded, Colors.indigo, s.centreStudy, s.centreStudyTip),
      (Icons.work_rounded, Colors.blue, s.centreWork, s.centreWorkTip),
      (Icons.favorite_rounded, Colors.pink, s.centreHealth, s.centreHealthTip),
      (Icons.home_rounded, Colors.orange, s.centreHomes, s.centreHomesTip),
      (Icons.shield_rounded, Colors.green, s.centreCover, s.centreCoverTip),
      (
        Icons.flight_takeoff_rounded,
        Colors.cyan,
        s.centreTravel,
        s.centreTravelTip
      ),
      (Icons.restart_alt_rounded, Colors.red, s.centreReset, s.centreResetTip),
      (
        Icons.groups_rounded,
        Colors.deepPurple,
        s.centreData,
        s.b40SamplesPercentiles140M4041(
            incomeSourceText(context, controller.engine.incomeData?.surveyYear))
      ),
    ];
    final questions = <_Topic>[
      (
        Icons.insights_rounded,
        Colors.purple,
        s.centreWhy,
        player?.isMinor == true ? s.youthRules : s.centreWhyTip
      ),
      (
        Icons.work_outline_rounded,
        Colors.blue,
        s.centreFired,
        s.centreFiredTip
      ),
      (
        Icons.school_outlined,
        Colors.indigo,
        s.centreCombine,
        s.centreCombineTip
      ),
      (
        Icons.account_balance_wallet_outlined,
        Colors.orange,
        s.centreEmpty,
        s.centreEmptyTip
      ),
      (
        Icons.savings_outlined,
        Colors.teal,
        s.centreInterest,
        s.centreInterestTip
      ),
    ];

    Widget heading(String title) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 12),
        child: Semantics(
            header: true,
            child: Text(title,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800))));
    Widget section(String title, List<_Topic> topics) =>
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          heading(title),
          Card(
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: Column(children: [
                for (final (index, topic) in topics.indexed) ...[
                  if (index > 0)
                    const Divider(height: 1, indent: 16, endIndent: 16),
                  ExpansionTile(
                      key: PageStorageKey(topic.$3),
                      shape: const Border(),
                      collapsedShape: const Border(),
                      tilePadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      leading: _Badge(topic),
                      title: Text(topic.$3, style: theme.textTheme.titleSmall),
                      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        Text(topic.$4,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(height: 1.5))
                      ]),
                ],
              ])),
        ]);

    return Scaffold(
      appBar: AppBar(title: Text(s.centreTitle)),
      body: SafeArea(
          child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
                  child: LayoutBuilder(builder: (context, limits) {
                    final width = limits.maxWidth /
                        (MediaQuery.textScalerOf(context).scale(14) / 14);
                    final columns = width >= 820
                        ? 3
                        : width >= 540
                            ? 2
                            : 1;
                    final left = section(s.centreExplore, features);
                    final right = section(s.centreFaq, questions);
                    return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  gradient: const LinearGradient(colors: [
                                    Color(0xff103c49),
                                    Color(0xff116651)
                                  ], end: Alignment.bottomRight)),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(children: [
                                      if (player != null && width > 235) ...[
                                        CircleAvatar(
                                            backgroundColor:
                                                const Color(0xffffdb91),
                                            radius: width > 540 ? 40 : 28,
                                            child: AvatarPortrait(
                                                id: player.avatarId,
                                                size: width > 540 ? 80 : 56)),
                                        const SizedBox(width: 14),
                                      ],
                                      Expanded(
                                          child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                            Text(s.centreWelcome,
                                                style: theme
                                                    .textTheme.titleLarge
                                                    ?.copyWith(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.w900)),
                                            const SizedBox(height: 4),
                                            Text(s.centreIntro,
                                                style: const TextStyle(
                                                    color: Colors.white)),
                                          ])),
                                    ]),
                                    const SizedBox(height: 16),
                                    Wrap(spacing: 12, runSpacing: 8, children: [
                                      if (player != null)
                                        FilledButton.icon(
                                            style: FilledButton.styleFrom(
                                                backgroundColor:
                                                    const Color(0xffffdb91),
                                                foregroundColor:
                                                    const Color(0xff302406)),
                                            onPressed: () =>
                                                TutorialScreen.replay(
                                                    context, player),
                                            icon: const Icon(
                                                Icons.play_circle_fill_rounded),
                                            label: Text(s.replayTutorial)),
                                      OutlinedButton.icon(
                                          style: OutlinedButton.styleFrom(
                                              foregroundColor: Colors.white,
                                              side: const BorderSide(
                                                  color: Colors.white70)),
                                          onPressed: () => Navigator.of(context)
                                              .push(MaterialPageRoute<void>(
                                                  builder: (_) =>
                                                      const GlossaryScreen())),
                                          icon: const Icon(
                                              Icons.menu_book_rounded),
                                          label: Text(s.glossaryTitle)),
                                    ]),
                                  ])),
                          heading(s.centreStart),
                          for (var start = 0;
                              start < steps.length;
                              start += columns)
                            Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: IntrinsicHeight(
                                    child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                      for (var i = 0; i < columns; i++) ...[
                                        if (i != 0) const SizedBox(width: 10),
                                        Expanded(
                                            child: _StepCard(steps[start + i],
                                                start + i + 1)),
                                      ],
                                    ]))),
                          if (width >= 820)
                            Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: left),
                                  const SizedBox(width: 18),
                                  Expanded(child: right),
                                ])
                          else ...[left, right],
                        ]);
                  }),
                ),
              ))),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.topic);
  final _Topic topic;
  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).brightness == Brightness.dark
        ? topic.$2.shade200
        : topic.$2.shade800;
    return DecoratedBox(
        decoration: BoxDecoration(
            color: accent.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(12)),
        child: Padding(
            padding: const EdgeInsets.all(9),
            child: Icon(topic.$1, size: 20, color: accent)));
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard(this.topic, this.number);
  final _Topic topic;
  final int number;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
        margin: EdgeInsets.zero,
        child: Padding(
            padding: const EdgeInsets.all(14),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                _Badge(topic),
                const SizedBox(width: 10),
                Expanded(
                    child: Text('$number. ${topic.$3}',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)))
              ]),
              const SizedBox(height: 10),
              Text(topic.$4,
                  style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant, height: 1.4)),
            ])));
  }
}
