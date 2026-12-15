import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'common.dart';
import '../avatar_mood.dart';
import 'mood_portrait.dart';

class WorkloadRecap extends StatelessWidget {
  const WorkloadRecap(this.player, {super.key});
  final PlayerState player;
  @override
  Widget build(BuildContext context) => Text(
      "${appStrings(context).localeName == 'ms' ? 'Beban kerja' : 'Workload'} · +${player.workloadStress} ${translate(context, 'Stress')}${player.activeShifts == null ? '' : ' · ${translate(context, player.activeShifts!.label)} +${ringgit(player.activeShifts!.monthlyPay)}'}");
}

class RecapHeader extends StatelessWidget {
  const RecapHeader(
      {super.key,
      required this.result,
      required this.avatarId,
      required this.wellbeing});
  final String avatarId;
  final HouseholdWellbeing wellbeing;
  final MonthResult result;

  @override
  Widget build(BuildContext context) {
    final mood = AvatarMood.forRecap(result, wellbeing);
    final positive = result.positive;
    final color = positive ? const Color(0xff164d40) : const Color(0xff492840);
    return DecoratedBox(
      decoration: BoxDecoration(
          color: color,
          image: DecorationImage(
            image: const AssetImage('assets/images/street/grocer.jpg'),
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            colorFilter: ColorFilter.mode(
                color.withValues(alpha: .38), BlendMode.srcATop),
          )),
      child: DecoratedBox(
          decoration: BoxDecoration(
              gradient: LinearGradient(
            colors: [
              color,
              color.withValues(alpha: .96),
              color.withValues(alpha: .24)
            ],
            stops: const [0, .60, 1],
          )),
          child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(appStrings(context).recapHeading,
                          style: const TextStyle(color: Colors.white)),
                      const SizedBox(height: 4),
                      AppText(
                          positive ? 'Month complete!' : 'A difficult month',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900)),
                      if (result.graduated)
                        Text(appStrings(context).moodGraduation,
                            style: const TextStyle(
                                color: Color(0xffffe5ac),
                                fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      DecoratedBox(
                          decoration: BoxDecoration(
                              color: const Color(0xffffe5ac),
                              borderRadius: BorderRadius.circular(14)),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              child: Wrap(spacing: 10, children: [
                                const AppText('Budget Score',
                                    style: TextStyle(color: Color(0xff483126))),
                                Text('${result.score}/100',
                                    style: const TextStyle(
                                        color: Color(0xff483126),
                                        fontWeight: FontWeight.w900)),
                              ]))),
                    ])),
                const SizedBox(width: 10),
                MoodPortrait(
                    id: avatarId,
                    mood: mood,
                    size: MediaQuery.sizeOf(context).width < 380 ? 62 : 84),
              ]))),
    );
  }
}

class RecapPanel extends StatelessWidget {
  const RecapPanel(
      {super.key,
      required this.tint,
      required this.icon,
      required this.label,
      required this.child});
  final Color tint;
  final IconData icon;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final accent = dark ? Color.lerp(tint, Colors.white, .58)! : tint;
    return DecoratedBox(
      decoration: BoxDecoration(
          color: Color.alphaBlend(accent.withValues(alpha: dark ? .16 : .09),
              theme.colorScheme.surface),
          borderRadius: BorderRadius.circular(16)),
      child: Padding(
          padding: const EdgeInsets.all(12),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 7),
              Expanded(
                  child: Text(label,
                      style: theme.textTheme.labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700)))
            ]),
            const SizedBox(height: 6),
            child,
          ])),
    );
  }
}

class RecapTotals extends StatelessWidget {
  const RecapTotals({super.key, required this.result});
  final MonthResult result;
  @override
  Widget build(BuildContext context) {
    final gain = result.balanceChange >= 0;
    final style = Theme.of(context)
        .textTheme
        .titleLarge
        ?.copyWith(fontWeight: FontWeight.w900);
    final money = RecapPanel(
        tint: gain ? const Color(0xff137353) : const Color(0xff99372a),
        icon: Icons.account_balance_wallet_rounded,
        label: translate(context, 'Net for the month'),
        child: Text(
            '${result.balanceChange > 0 ? '+' : ''}${ringgit(result.balanceChange)}',
            style: style));
    final xp = RecapPanel(
        tint: const Color(0xff643e96),
        icon: Icons.stars_rounded,
        label: translate(context, 'XP gained'),
        child: Text('+${result.xpGained} XP', style: style));
    if (MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(16) > 22) {
      return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [money, const SizedBox(height: 8), xp]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 3, child: money),
      const SizedBox(width: 8),
      Expanded(flex: 2, child: xp)
    ]);
  }
}
