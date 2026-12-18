import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';

Future<CareerPath?> showCareerPicker(
  BuildContext context, {
  required CareerLevel level,
  PlayerState? applicant,
  required CareerPath selected,
  Map<String, CareerProgress> progress = const {},
  bool readOnly = false,
  Map<CareerPath, String> unavailable = const {},
  String? confirmLabel,
}) =>
    showDialog<CareerPath>(
      context: context,
      builder: (_) => _CareerPicker(
          level: level,
          applicant: applicant,
          selected: selected,
          progress: progress,
          readOnly: readOnly,
          unavailable: unavailable,
          confirmLabel: confirmLabel),
    );

class _CareerPicker extends StatefulWidget {
  const _CareerPicker(
      {required this.level,
      this.applicant,
      required this.selected,
      required this.progress,
      required this.readOnly,
      required this.unavailable,
      required this.confirmLabel});
  final PlayerState? applicant;
  final Map<CareerPath, String> unavailable;
  final String? confirmLabel;
  final CareerLevel level;
  final CareerPath selected;
  final Map<String, CareerProgress> progress;
  final bool readOnly;

  @override
  State<_CareerPicker> createState() => _CareerPickerState();
}

class _CareerPickerState extends State<_CareerPicker> {
  late CareerPath? selected = !widget.unavailable.containsKey(widget.selected)
      ? widget.selected
      : CareerPath.values
          .where((path) => !widget.unavailable.containsKey(path))
          .firstOrNull;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final theme = Theme.of(context);
    return Dialog(
      key: const ValueKey('career-picker'),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(Icons.work_history_rounded,
                      color: theme.colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(strings.careerJobRanks,
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900))),
                  IconButton(
                      tooltip: strings.closeCareerPopup,
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded)),
                ]),
                const SizedBox(height: 6),
                AppText(
                    widget.applicant == null
                        ? widget.level.label
                        : strings.careerRole,
                    style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 18),
                LayoutBuilder(builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 720
                      ? 3
                      : constraints.maxWidth >= 480
                          ? 2
                          : 1;
                  final cards = [
                    for (final path in CareerPath.values)
                      _JobCard(
                        path: path,
                        level: widget.applicant?.levelFor(path) ?? widget.level,
                        applicant: widget.applicant,
                        selected: selected == path,
                        progress: widget.progress[path.name] ??
                            const CareerProgress(),
                        readOnly: widget.readOnly,
                        unavailable: widget.unavailable[path],
                        onTap: widget.readOnly ||
                                widget.unavailable.containsKey(path)
                            ? null
                            : () => setState(() => selected = path),
                      ),
                  ];
                  return Column(children: [
                    for (var i = 0; i < cards.length; i += columns)
                      Padding(
                          padding: EdgeInsets.only(top: i == 0 ? 0 : 12),
                          child: IntrinsicHeight(
                              child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                for (var j = 0; j < columns; j++) ...[
                                  if (j > 0) const SizedBox(width: 12),
                                  Expanded(
                                      child: i + j < cards.length
                                          ? cards[i + j]
                                          : const SizedBox()),
                                ],
                              ]))),
                  ]);
                }),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(strings.jobsProgressExplanation,
                      style: theme.textTheme.bodySmall?.copyWith(height: 1.5)),
                ),
                const SizedBox(height: 18),
                Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      key: const ValueKey('confirm-career'),
                      onPressed: widget.readOnly || selected != null
                          ? () => Navigator.pop(
                              context, widget.readOnly ? null : selected)
                          : null,
                      icon: Icon(widget.readOnly
                          ? Icons.check_rounded
                          : Icons.arrow_forward_rounded),
                      label: Text(widget.readOnly
                          ? strings.closeCareerPopup
                          : widget.confirmLabel ??
                              strings.chooseThisOccupation),
                    )),
              ]),
        ),
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard(
      {required this.path,
      required this.applicant,
      required this.level,
      required this.selected,
      required this.progress,
      required this.readOnly,
      required this.onTap,
      required this.unavailable});
  final PlayerState? applicant;
  final String? unavailable;
  final CareerPath path;
  final CareerLevel level;
  final bool selected;
  final CareerProgress progress;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = appStrings(context);
    final color = switch (path) {
      CareerPath.service => const Color(0xFF0D7665),
      CareerPath.technical => const Color(0xFF215DA8),
      CareerPath.business => const Color(0xFF7441A8),
    };
    final accent = theme.brightness == Brightness.dark
        ? Color.lerp(color, Colors.white, .5)!
        : color;
    return Semantics(
      button: !readOnly,
      enabled: readOnly ? null : onTap != null,
      selected: selected,
      child: AnimatedContainer(
        key: ValueKey('job-card-${path.name}'),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: .10)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: selected ? accent : theme.colorScheme.outlineVariant,
              width: 2),
          boxShadow: [
            BoxShadow(
                color: accent.withValues(alpha: .12),
                offset: const Offset(0, 4))
          ],
        ),
        child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(
                              switch (path) {
                                CareerPath.service => Icons.storefront_rounded,
                                CareerPath.technical =>
                                  Icons.local_shipping_outlined,
                                CareerPath.business =>
                                  Icons.support_agent_rounded,
                              },
                              color: accent,
                              size: 28),
                          const Spacer(),
                          if (selected)
                            Icon(Icons.check_circle_rounded, color: accent),
                        ]),
                        const SizedBox(height: 12),
                        ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 48),
                            child: AppText(path.occupationForLevel(level),
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800))),
                        const SizedBox(height: 8),
                        if (unavailable case final reason?)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(reason,
                                style:
                                    TextStyle(color: theme.colorScheme.error)),
                          ),
                        CareerPayPreview(path: path, level: level),
                        if (applicant case final p?) ...[
                          AppText(level.label,
                              style: theme.textTheme.labelLarge),
                          if (p.qualificationBonus(path) > 0)
                            CareerBonusLine(player: p, path: path),
                          if (!p.education.needsChoice &&
                              !p.education.fullTimeStudent &&
                              unavailable == null)
                            Text(
                                '${strings.careerMax} · ${p.interviewChance(path, 2)}%',
                                style: theme.textTheme.bodySmall),
                        ],
                        if (level != CareerLevel.values.last)
                          Text(
                              '${strings.nextCareer} · ${translate(context, path.occupationForLevel(CareerLevel.values[level.index + 1]))}'),
                        if (readOnly || progress.completedJobs > 0) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                                color: accent.withValues(alpha: .12),
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                                progress.isSenior
                                    ? strings.seniorRank
                                    : strings.juniorRank,
                                style: theme.textTheme.labelMedium?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w800)),
                          ),
                          const Spacer(),
                          if (readOnly)
                            Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: selected
                                    ? Text(strings.currentCareer,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(color: accent))
                                    : const SizedBox(height: 16)),
                          const SizedBox(height: 12),
                          Text(
                              strings
                                  .jobsDone(progress.completedJobs.toString()),
                              style: theme.textTheme.bodySmall),
                          const SizedBox(height: 4),
                          Text(
                              strings.careerEarnings(
                                  ringgit(progress.totalEarnings)),
                              style: theme.textTheme.bodySmall),
                          const SizedBox(height: 12),
                          Text(
                              progress.isSenior
                                  ? strings.seniorRankReached
                                  : strings.jobsToSenior(
                                      progress.jobsUntilSenior.toString()),
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant)),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                              value: progress.rankProgress,
                              color: accent,
                              backgroundColor: accent.withValues(alpha: .12),
                              borderRadius: BorderRadius.circular(8),
                              minHeight: 6),
                          const SizedBox(height: 6),
                          Text('${(progress.rankProgress * 100).round()}%',
                              style: theme.textTheme.labelLarge?.copyWith(
                                  color: accent, fontWeight: FontWeight.w900)),
                        ],
                      ])),
            )),
      ),
    );
  }
}

class CareerBonusLine extends StatelessWidget {
  const CareerBonusLine({super.key, required this.player, required this.path});
  final PlayerState player;
  final CareerPath path;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    return Text(
        [
          '${s.careerBonus} +${player.qualificationBonus(path)}',
          if (player.matchesField(path))
            '${s.careerMatch} +${player.fieldBonus(path)}'
        ].join(' · '),
        style: Theme.of(context)
            .textTheme
            .labelMedium
            ?.copyWith(color: Theme.of(context).colorScheme.primary));
  }
}

class CareerOutlook extends StatelessWidget {
  const CareerOutlook({super.key, required this.player, required this.plan});
  final PlayerState player;
  final Education plan;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final future =
        player.copyWith(education: player.education.withCompletedCourse(plan));
    final match = future.education.credentialField?.relatedCareer;
    final first = match ?? player.careerPath;
    return Card.outlined(
        margin: const EdgeInsets.only(top: 10),
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
            leading: Icon(Icons.trending_up_rounded,
                color: theme.colorScheme.primary),
            title: Text(s.careerAfter,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            subtitle: AppText(first.occupationForLevel(future.levelFor(first))),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            children: [
              Text(plan.path.preUniversity ? s.careerPre : s.careerFuture,
                  style: theme.textTheme.bodySmall),
              if (plan.path == LifePath.masters)
                Text(s.careerLeadRule, style: theme.textTheme.bodySmall),
              const SizedBox(height: 10),
              Text(s.careerPoints, style: theme.textTheme.labelMedium),
              for (final path in [
                first,
                ...CareerPath.values.where((p) => p != first)
              ]) ...[
                const Divider(height: 18),
                AppText(path.occupationForLevel(future.levelFor(path)),
                    style: theme.textTheme.titleSmall),
                CareerPayPreview(path: path, level: future.levelFor(path)),
                CareerBonusLine(player: future, path: path),
              ]
            ]));
  }
}

class CareerPayPreview extends StatelessWidget {
  const CareerPayPreview({super.key, required this.path, required this.level, this.compact = false});
  final bool compact;
  final CareerPath path;
  final CareerLevel level;

  @override
  Widget build(BuildContext context) {
    final benchmark = path.salaryBenchmark(level);
    const spread = CareerPath.salaryOfferSpread;
    final range =
        '${ringgit(benchmark * (1 - spread))} - ${ringgit(benchmark * (1 + spread))}';
    if (compact) {
      return Text(range, style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.greenAccent.shade100 : Colors.green.shade900,
        fontWeight: FontWeight.w800));
    }
    const label = 'Fixed monthly salary offer';
    return Text('${translate(context, label)} · $range',
        style: Theme.of(context).textTheme.bodySmall);
  }
}
