part of 'models.dart';

enum Milestone {
  firstThousand(
      100, 'First Thousand', 'Build RM1,000 in savings from completed months.'),
  tenThousand(
      300, 'Five figures', 'Build RM10,000 in savings from completed months.'),
  debtFree(150, 'Debt Free',
      'Pay off your last outstanding loan, instalment or PTPTN balance.'),
  graduate(200, 'Graduate', 'Complete a tertiary programme during play.'),
  promotion(150, 'Climbing the Ladder', 'Accept a career promotion.'),
  balanced(150, 'Balanced Life',
      'Finish three months in a row with Health and Joy at 60 or more and Stress at 40 or less.'),
  recovery(120, 'Financial Survivor',
      'Get hired while searching for work after job loss.'),
  reserve(200, 'Emergency Ready',
      'Build savings worth three months of your current household essentials.');

  const Milestone(this.xp, this.title, this.description);
  final int xp;
  final String title, description;

  bool available(PlayerState p) =>
      !p.isMinor ||
      switch (this) {
        firstThousand || tenThousand || balanced => true,
        _ => false,
      };
}

/// Household progress is separate from the monthly quest list and bank
/// balance. Starting wealth, new borrowing and asset sales cannot earn badges.
class MilestoneProgress {
  const MilestoneProgress(
      {this.savedCents = 0, this.balancedMonths = 0, this.unlocked = const {}});
  final int savedCents;
  final int balancedMonths;
  final Map<String, int> unlocked;

  factory MilestoneProgress.fromJson(Map<String, dynamic>? json) =>
      MilestoneProgress(
        savedCents: (json?['savedCents'] as int?) ?? 0,
        balancedMonths: (json?['balancedMonths'] as int?) ?? 0,
        unlocked: Map<String, int>.from(json?['unlocked'] as Map? ?? const {}),
      );
  Map<String, dynamic> toJson() => {
        'savedCents': savedCents,
        'balancedMonths': balancedMonths,
        'unlocked': unlocked
      };

  bool has(Milestone badge) => unlocked.containsKey(badge.name);

  static bool hasDebt(PlayerState p) =>
      p.education.debt > 0 ||
      p.loans.any((loan) => loan.active) ||
      p.assets.any((a) => a.remainingBalance > 0);

  static PlayerState award(
      PlayerState player, Iterable<Milestone> badges, int month) {
    final fresh = badges.toSet().where((b) => !player.milestones.has(b));
    if (fresh.isEmpty) return player;
    final xp = player.xp + fresh.fold<int>(0, (sum, b) => sum + b.xp);
    return player.copyWith(
        xp: xp,
        level: 1 + xp ~/ 500,
        milestones: MilestoneProgress(
          savedCents: player.milestones.savedCents,
          balancedMonths: player.milestones.balancedMonths,
          unlocked: {
            ...player.milestones.unlocked,
            for (final b in fresh) b.name: month
          },
        ));
  }

  static PlayerState afterPayment(PlayerState before, PlayerState after) =>
      hasDebt(before) && !hasDebt(after)
          ? award(after, [Milestone.debtFree], before.month)
          : after;

  PlayerState closeMonth(
    PlayerState before,
    PlayerState after, {
    required double net,
    required bool needsCovered,
    required bool graduated,
    required int reserveGoalCents,
  }) {
    final w = after.wellbeing;
    final streak = w.health >= 60 && w.joy >= 60 && w.stress <= 40
        ? balancedMonths + 1
        : 0;
    final change = needsCovered || net < 0 ? (net * 100).round() : 0;
    final total = savedCents + change;
    final savings = total < 0 ? 0 : total;
    final updated = after.copyWith(
        milestones: MilestoneProgress(
            savedCents: savings, balancedMonths: streak, unlocked: unlocked));
    return award(
        updated,
        [
          if (savings >= 100000) Milestone.firstThousand,
          if (savings >= 1000000) Milestone.tenThousand,
          if (streak >= 3) Milestone.balanced,
          if (graduated) Milestone.graduate,
          if (hasDebt(before) && !hasDebt(after)) Milestone.debtFree,
          if (!before.isMinor &&
              reserveGoalCents > 0 &&
              savings >= reserveGoalCents &&
              (after.bankBalance * 100).round() >= reserveGoalCents)
            Milestone.reserve,
        ],
        before.month);
  }
}
