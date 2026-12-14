import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import 'common.dart';

extension _Medal on Milestone {
  (IconData, Color) get art => switch (this) {
        Milestone.firstThousand => (
            Icons.savings_rounded,
            const Color(0xff00866b)
          ),
        Milestone.tenThousand => (
            Icons.diamond_rounded,
            const Color(0xff535ac6)
          ),
        Milestone.debtFree => (
            Icons.lock_open_rounded,
            const Color(0xff337abc)
          ),
        Milestone.graduate => (Icons.school_rounded, const Color(0xff8550ac)),
        Milestone.promotion => (
            Icons.trending_up_rounded,
            const Color(0xffaa5a11)
          ),
        Milestone.balanced => (Icons.favorite_rounded, const Color(0xffc14764)),
        Milestone.recovery => (Icons.work_rounded, const Color(0xff26679a)),
        Milestone.reserve => (Icons.shield_rounded, const Color(0xff077674)),
      };
}

class AchievementBoard extends StatelessWidget {
  const AchievementBoard({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final p = controller.player!;
    final progress = p.milestones;
    final s = appStrings(context);
    final earned = Milestone.values.where(progress.has);
    final xp = earned.fold<int>(0, (sum, b) => sum + b.xp);
    final badges = [
      ...earned,
      ...Milestone.values.where((b) => !progress.has(b) && b.available(p)),
      ...Milestone.values.where((b) => !progress.has(b) && !b.available(p)),
    ];
    return SingleChildScrollView(
        key: const PageStorageKey('achievement-board'),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Center(
            child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1060),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DecoratedBox(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: const LinearGradient(colors: [
                                Color(0xff312760),
                                Color(0xff5e429c)
                              ])),
                          child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Row(children: [
                                const Icon(Icons.emoji_events_rounded,
                                    color: Color(0xffffd675), size: 48),
                                const SizedBox(width: 16),
                                Expanded(
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                      Wrap(
                                          alignment: WrapAlignment.spaceBetween,
                                          spacing: 16,
                                          children: [
                                            Text(
                                                s.recapQuestCount(
                                                    '${earned.length}',
                                                    '${badges.length}'),
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w800)),
                                            Text('+$xp XP',
                                                style: const TextStyle(
                                                    color: Color(0xffffd675),
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.w800))
                                          ]),
                                      const SizedBox(height: 10),
                                      LinearProgressIndicator(
                                          value: earned.length / badges.length,
                                          color: const Color(0xffffd675),
                                          backgroundColor: Colors.white24,
                                          minHeight: 7,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                    ]))
                              ]))),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Text(s.badgeHelp,
                              style: Theme.of(context).textTheme.bodySmall)),
                      LayoutBuilder(builder: (context, box) {
                        final columns = box.maxWidth >= 970
                            ? 3
                            : box.maxWidth >= 650
                                ? 2
                                : 1;
                        final width =
                            (box.maxWidth - 12 * (columns - 1)) / columns;
                        return Wrap(spacing: 12, runSpacing: 12, children: [
                          for (final b in badges)
                            SizedBox(
                                width: width,
                                child: _BadgeCard(
                                    badge: b,
                                    player: p,
                                    reserveGoal:
                                        controller.engine.reserveGoalCents(p)))
                        ]);
                      })
                    ]))));
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard(
      {required this.badge, required this.player, required this.reserveGoal});
  final Milestone badge;
  final PlayerState player;
  final int reserveGoal;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final progress = player.milestones;
    final month = progress.unlocked[badge.name];
    final earned = month != null;
    final available = badge.available(player);
    final (icon, color) = badge.art;
    final ink = theme.brightness == Brightness.dark
        ? Color.lerp(color, Colors.white, .45)!
        : color;
    final savings = progress.savedCents;
    final (value, goal) = switch (badge) {
      Milestone.firstThousand => (savings, 100000),
      Milestone.tenThousand => (savings, 1000000),
      Milestone.reserve => (
          math.max(0, math.min(savings, (player.bankBalance * 100).round())),
          reserveGoal
        ),
      Milestone.balanced => (progress.balancedMonths, 3),
      Milestone.graduate
          when player.education.studying || player.education.paused =>
        (player.education.monthsStudied, player.education.duration),
      _ => (0, 1)
    };
    final monetary = badge == Milestone.reserve ||
        badge == Milestone.firstThousand ||
        badge == Milestone.tenThousand;
    final caption = earned
        ? '${s.badgeEarned} $month'
        : !available
            ? s.badgeLater
            : monetary
                ? '${ringgit(value / 100)} / ${ringgit(goal / 100)}'
                : goal > 1
                    ? '$value / $goal'
                    : s.badgeProgress;
    return Card(
        key: ValueKey('badge-${badge.name}'),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
                color: earned ? ink : theme.colorScheme.outlineVariant)),
        child: Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                CircleAvatar(
                    radius: 25,
                    backgroundColor:
                        earned ? color : ink.withValues(alpha: .13),
                    child: Icon(icon,
                        color: earned ? Colors.white : ink, size: 26)),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      AppText(badge.title,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900)),
                      Text('+${badge.xp} XP',
                          style: theme.textTheme.labelLarge?.copyWith(
                              color: ink, fontWeight: FontWeight.w800))
                    ])),
                Icon(
                    earned
                        ? Icons.verified_rounded
                        : Icons.lock_outline_rounded,
                    size: 20,
                    color: earned ? ink : theme.colorScheme.outline),
              ]),
              const SizedBox(height: 10),
              AppText(badge.description),
              const SizedBox(height: 14),
              if (available || earned)
                LinearProgressIndicator(
                    value: earned
                        ? 1
                        : (value / math.max(1, goal)).clamp(0.0, 1.0),
                    color: ink,
                    backgroundColor: ink.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(9),
                    minHeight: 6),
              const SizedBox(height: 7),
              Text(caption,
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: earned ? ink : null)),
            ])));
  }
}

class AchievementRecap extends StatelessWidget {
  const AchievementRecap(this.badges, {super.key});
  final List<Milestone> badges;
  @override
  Widget build(BuildContext context) => Card(
      color: Theme.of(context).colorScheme.tertiaryContainer,
      margin: const EdgeInsets.only(top: 10),
      child: Padding(
          padding: const EdgeInsets.all(14),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(appStrings(context).badgeNew,
                style: Theme.of(context).textTheme.titleMedium),
            for (final b in badges)
              Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(children: [
                    Icon(b.art.$1),
                    const SizedBox(width: 8),
                    Expanded(child: AppText(b.title)),
                    Text('+${b.xp} XP')
                  ]))
          ])));
}
