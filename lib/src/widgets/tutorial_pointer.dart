import 'dart:math' as math;

import 'package:flutter/material.dart';

enum TutorialTarget {
  balance,
  shop,
  purchases,
  quest,
  asset,
  endMonth,
}

class TutorialTargets extends InheritedWidget {
  const TutorialTargets(
      {super.key, required this.target, required super.child});

  final TutorialTarget? target;

  static bool pointsTo(BuildContext context, TutorialTarget target) =>
      context.dependOnInheritedWidgetOfExactType<TutorialTargets>()?.target ==
      target;

  @override
  bool updateShouldNotify(TutorialTargets oldWidget) =>
      target != oldWidget.target;
}

/// Highlights a real control without covering its hit area or adding a
/// separate accessibility stop. The hand settles after three taps.
class TutorialPointer extends StatelessWidget {
  const TutorialPointer({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!active) return child;
    final colors = Theme.of(context).colorScheme;
    return Stack(
      // Keep the button's width when its parent gives it tight constraints.
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: colors.tertiary, width: 2),
                borderRadius:
                    BorderRadius.circular(child is ButtonStyleButton ? 99 : 14),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          top: -7,
          end: -7,
          child: IgnorePointer(
            child: ExcludeSemantics(
              child: TweenAnimationBuilder<double>(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 1700),
                tween: Tween(begin: 0, end: 3),
                builder: (context, value, child) => Transform.translate(
                  offset: Offset(0, 4.0 * (1 - math.cos(value * 2 * math.pi))),
                  child: child,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.tertiary,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.touch_app_rounded,
                        color: colors.onTertiary, size: 19),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
