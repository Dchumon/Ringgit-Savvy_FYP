import 'package:flutter/material.dart';
import '../app.dart';
import '../avatar_mood.dart';
import '../localization.dart';
import '../models.dart';
import 'mood_portrait.dart';

void acceptPromotion(
    BuildContext context, GameController controller, TierPromotionOffer offer) {
  final before = controller.player;
  if (before == null || !identical(before.availablePromotion, offer)) return;
  controller.respondToPromotion(offer, accept: true);
  final next = controller.player;
  if (next == null || identical(next, before)) return;
  showCareerReaction(context, next,
      promoted: true,
      unlocked: !before.milestones.has(Milestone.promotion) &&
          next.milestones.has(Milestone.promotion));
}

void showCareerReaction(BuildContext context, PlayerState player,
    {required bool promoted, bool unlocked = false}) {
  final s = appStrings(context);
  final mood = promoted
      ? AvatarMood.excited
      : unlocked
          ? AvatarMood.celebrating
          : AvatarMood.cheerful;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Row(children: [
          MoodPortrait(id: player.avatarId, mood: mood, size: 52),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(promoted ? s.moodPromotion : s.jobHired),
                if (promoted) AppText(player.occupation),
                if (unlocked)
                  AppText((promoted ? Milestone.promotion : Milestone.recovery)
                      .title),
              ])),
        ])));
}
