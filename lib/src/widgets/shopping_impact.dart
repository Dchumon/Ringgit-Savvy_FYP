import 'package:flutter/material.dart';
import '../localization.dart';
import '../models.dart';
import 'common.dart';
import 'household_wellbeing.dart';

class MeterChanges extends StatelessWidget {
  const MeterChanges(this.delta, {super.key, this.compact = false});
  final WellbeingDelta delta;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final changes = Wrap(spacing: 6, runSpacing: 4, children: [
      for (final (name, value, icon, colour) in [
        ('Health', delta.health, Icons.favorite_rounded, Colors.pink),
        ('Stress', delta.stress, Icons.spa_rounded, Colors.teal),
        (
          'Joy',
          delta.joy,
          Icons.sentiment_satisfied_alt_rounded,
          Colors.deepPurple
        ),
      ])
        if (value != 0)
          Tooltip(
              message: translate(context, name),
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: colour.withValues(alpha: dark ? .22 : .09),
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 2),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(icon,
                            size: 15,
                            color: dark ? colour.shade200 : colour.shade700),
                        const SizedBox(width: 3),
                        Text(
                            [
                              if (!compact) translate(context, name),
                              signedPoints(value)
                            ].join(' '),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(fontWeight: FontWeight.w800)),
                      ]))))
    ]);
    return compact ? FittedBox(fit: BoxFit.scaleDown, child: changes) : changes;
  }
}

class EventReminder extends StatelessWidget {
  const EventReminder(this.effect, this.heading,
      {super.key, this.completed = false});
  final FollowUp effect;
  final String heading;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer.withValues(alpha: .55),
            borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(
              spacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Icon(Icons.event_repeat_rounded, size: 16),
                Text(heading, style: theme.textTheme.labelLarge),
                if (effect.cost > 0)
                  Text('-${ringgit(effect.cost)}',
                      style: theme.textTheme.labelLarge)
              ]),
          const SizedBox(height: 3),
          if (completed && effect.canResolveInShop)
            Text(appStrings(context).townCalled,
                style: theme.textTheme.bodySmall)
          else
            AppText(effect.message, style: theme.textTheme.bodySmall),
          if (effect.effect != noChange) ...[
            const SizedBox(height: 5),
            MeterChanges(effect.effect)
          ],
        ]));
  }
}
