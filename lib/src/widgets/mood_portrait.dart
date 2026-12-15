import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../avatar_mood.dart';
import '../avatars.dart';
import '../localization.dart';

part 'portrait_features.dart';

extension MoodPresentation on AvatarMood {
  String label(AppLocalizations s) => switch (this) {
        AvatarMood.cheerful => s.moodCheerful,
        AvatarMood.steady => s.moodSteady,
        AvatarMood.worried => s.moodWorried,
        AvatarMood.tired => s.moodTired,
        AvatarMood.low => s.moodLow,
        AvatarMood.disappointed => s.moodDisappointed,
        AvatarMood.excited => s.moodExcited,
        AvatarMood.proud => s.moodProud,
        AvatarMood.celebrating => s.moodCelebrating,
      };

  String tip(AppLocalizations s) => switch (this) {
        AvatarMood.cheerful => s.moodCheerfulTip,
        AvatarMood.tired => s.moodTiredTip,
        AvatarMood.low => s.moodLowTip,
        AvatarMood.worried => s.moodWorriedTip,
        _ => s.moodSteadyTip,
      };

  (Color, Color, IconData) get style => switch (this) {
        AvatarMood.steady => (
            const Color(0xffd1f4e8),
            const Color(0xff187360),
            Icons.spa_rounded
          ),
        AvatarMood.cheerful => (
            const Color(0xffffecb4),
            const Color(0xffb84a18),
            Icons.wb_sunny_rounded
          ),
        AvatarMood.worried => (
            const Color(0xffffd7bf),
            const Color(0xffb84128),
            Icons.bolt_rounded
          ),
        AvatarMood.tired => (
            const Color(0xffe7deff),
            const Color(0xff604792),
            Icons.bedtime_rounded
          ),
        AvatarMood.low => (
            const Color(0xffdbeaff),
            const Color(0xff38678d),
            Icons.cloud_rounded
          ),
        AvatarMood.disappointed => (
            const Color(0xffdfdeef),
            const Color(0xff655683),
            Icons.water_drop_rounded
          ),
        AvatarMood.excited => (
            const Color(0xffcaffec),
            const Color(0xff14735e),
            Icons.trending_up_rounded
          ),
        AvatarMood.proud => (
            const Color(0xffd4ebff),
            const Color(0xff204b89),
            Icons.school_rounded
          ),
        AvatarMood.celebrating => (
            const Color(0xffffe8ae),
            const Color(0xff994615),
            Icons.emoji_events_rounded
          ),
      };
}

/// The portrait keeps the selected artwork. The face, movement and badge reflect
/// the current state, without saving timers or changing the avatar ID.
class MoodPortrait extends StatelessWidget {
  const MoodPortrait(
      {super.key,
      required this.id,
      required this.mood,
      this.size = 64,
      this.active = true});
  final String id;
  final AvatarMood mood;
  final double size;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final avatar = GameAvatar.resolve(id);
    final (background, accent, icon) = mood.style;
    final motion = active &&
        !MediaQuery.disableAnimationsOf(context) &&
        TickerMode.valuesOf(context).enabled;
    final delighted = mood == AvatarMood.celebrating ||
        mood == AvatarMood.excited ||
        mood == AvatarMood.proud;
    final label = mood.label(appStrings(context));
    return Semantics(
        image: true,
        label: '${translate(context, avatar.label)}, $label',
        excludeSemantics: true,
        child: SizedBox.square(
            dimension: size,
            child: Stack(fit: StackFit.expand, children: [
              DecoratedBox(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color.lerp(background, Colors.white, .55)!,
                            background
                          ]),
                      border: Border.all(
                          width: 1.5, color: accent.withValues(alpha: .4)))),
              ClipOval(
                  child: Image.asset(avatar.asset,
                      fit: BoxFit.contain, cacheWidth: size > 72 ? 320 : 192,
                      frameBuilder: (context, child, frame, sync) {
                if (frame == null) return const SizedBox.shrink();
                // Only animate on entry and mood changes. Keep the bitmap out of the repaint loop.
                return TweenAnimationBuilder<double>(
                    key: ValueKey((avatar.id, mood, motion)),
                    tween: Tween(begin: motion ? 0.0 : 1.0, end: 1.0),
                    duration: motion
                        ? const Duration(milliseconds: 2400)
                        : Duration.zero,
                    child: RepaintBoundary(child: child),
                    builder: (context, t, art) {
                      final bob = math.sin(t * math.pi);
                      final lift = delighted
                          ? math.sin(t * math.pi * 3).abs() * (1 - t) * .075
                          : bob * .021;
                      return Transform.translate(
                          offset: Offset(0, -size * lift),
                          child: CustomPaint(
                              foregroundPainter: _Expression(avatar.id, mood,
                                  blink: t >= .48 && t < .54),
                              child: art));
                    });
              })),
              Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                      width: size * .35,
                      height: size * .35,
                      decoration: BoxDecoration(
                          color: accent,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.6)),
                      child:
                          Icon(icon, size: size * .218, color: Colors.white))),
            ])));
  }
}
