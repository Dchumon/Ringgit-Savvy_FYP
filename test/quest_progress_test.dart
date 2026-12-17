import 'dart:convert';
import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/loans.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/l10n/generated/app_localizations_ms.dart';
import 'package:rumah_ku_game/l10n/generated/legacy_messages.dart';
import 'home_fixture.dart';

void main() {
  final engine = GameEngine(random: Random(721));
  const quiet = LifeEvent('Quiet', 'No expense', 0, 'sparkles');
  PlayerState adult() => engine
      .createPlayer('A', 25, HouseholdTier.B40)
      .copyWith(bankBalance: 20000, monthlyIncome: 1215, quests: const []);
  PlayerState covered(PlayerState p) => p.copyWith(
      purchaseSpending: engine
          .essentialTargetsFor(p)
          .map((type, value) => MapEntry(type.label, value)));
  PlayerState reload(PlayerState p) =>
      PlayerState.fromJson(jsonDecode(jsonEncode(p.toJson())));
  test(
      'five distinct and restorable slots, 58 reachable quests across profiles',
      () {
    final all = <String>{};
    final ms = AppLocalizationsMs();
    for (final tier in HouseholdTier.values) {
      for (final profile in [
        adult().copyWith(age: 16),
        adult().copyWith(assets: const [testHome], monthlyIncome: 5000),
        adult().copyWith(education: const Education(path: LifePath.degree)),
        adult().copyWith(education: const Education(debt: 200)),
        adult().copyWith(
            monthlyIncome: 0,
            bankBalance: 0,
            employment: const Employment(seekingWork: true)),
      ]) {
        var p = profile.copyWith(tier: tier);
        for (var month = 1; month <= 60; month++) {
          p = engine.startQuestMonth(p.copyWith(month: month),
              previous: p.quests.map((q) => q.id).toSet());
          final ids = p.quests.map((q) => q.id).toSet();
          expect(ids.length, 5);
          expect(engine.restoreQuests(reload(p)).map((q) => q.id),
              orderedEquals(ids));
          if (p.isMinor) {
            expect(
                ids.intersection({
                  'pay_bills',
                  'funding',
                  'repayments',
                  'interview',
                  'read_payslip',
                  'cover_quiz',
                  'compare_menus',
                  'compare_flights',
                  'travel_budget',
                  'debt_check'
                }),
                isEmpty);
          }
          if (p.employment.seekingWork) {
            expect(ids, contains('interview'));
            expect(
                ids.intersection({
                  'pay_bills',
                  'save5',
                  'save10',
                  'save15',
                  'save25',
                  'budget_all',
                  'give',
                  'groceries',
                  'transit_plan'
                }),
                isEmpty);
          }
          for (final q in p.quests) {
            if (all.add(q.id)) {
              expect(translateSavedText(ms, q.title), isNot(q.title),
                  reason: q.id);
              expect(
                  translateSavedText(ms, q.description), isNot(q.description),
                  reason: q.id);
            }
          }
        }
      }
    }
    expect(all, containsAll(['read_payslip', 'cover_quiz', 'compare_menus']));
    expect(all, hasLength(58));
    for (final b in Milestone.values) {
      expect(translateSavedText(ms, b.title), isNot(b.title));
      expect(translateSavedText(ms, b.description), isNot(b.description));
    }
  });
  test(
      'starting wealth is excluded, savings survive reloads, badges and XP are issued once',
      () {
    final old = adult().toJson()..remove('milestones');
    // Net pay of RM1,215 leaves precisely RM1,000 after the targets.
    final first = PlayerState.fromJson(old).copyWith(monthlyIncome: 1376.45);
    expect(first.takeHome, 1215);
    expect(first.milestones.unlocked, isEmpty);
    expect(
        engine
            .endMonth(first, resolvedEvent: quiet)
            .player
            .milestones
            .savedCents,
        0);
    final close = engine.endMonth(covered(first), resolvedEvent: quiet);
    expect(close.result.newMilestones,
        containsAll([Milestone.firstThousand, Milestone.reserve]));
    expect(close.player.xp, close.result.xpGained);
    expect(close.player.level, 1 + close.player.xp ~/ 500);
    final saved = reload(close.player);
    expect(saved.milestones.savedCents, 100000);
    expect(saved.milestones.unlocked['reserve'], 1);
    final next = engine.endMonth(
        covered(saved.copyWith(monthlyIncome: 11998.03)),
        resolvedEvent: quiet);
    expect(next.result.newMilestones, [Milestone.tenThousand]);
    expect(next.player.xp - saved.xp, next.result.xpGained);
    final deficit = engine.endMonth(
        next.player
            .copyWith(monthlyIncome: 0, purchaseSpending: {'Groceries': 250}),
        resolvedEvent: quiet);
    expect(deficit.player.milestones.savedCents, 975000);
    expect(deficit.player.milestones.has(Milestone.tenThousand), isTrue);
    expect(adult().milestones.unlocked, isEmpty);
  });
  test(
      'balanced life uses three consecutive closing readings and resets on a bad month',
      () {
    PlayerState close(PlayerState p, int joy) => engine
        .endMonth(covered(p.copyWith(wellbeing: HouseholdWellbeing(joy: joy))),
            resolvedEvent: quiet)
        .player;
    var p = close(adult(), 70);
    expect(p.milestones.balancedMonths, 1);
    p = close(p, 10);
    expect(p.milestones.balancedMonths, 0);
    p = close(close(p, 70), 70);
    expect(p.milestones.has(Milestone.balanced), isFalse);
    expect(close(reload(p), 70).milestones.has(Milestone.balanced), isTrue);
  });
  test(
      'finishing a course, repaying the last debt, accepting a promotion and getting rehired',
      () {
    final p = adult();
    final grad = engine.endMonth(
        p.copyWith(
            education:
                const Education(path: LifePath.degree, monthsStudied: 35)),
        resolvedEvent: quiet);
    expect(grad.result.newMilestones, contains(Milestone.graduate));
    final offer = personalLoanOffers.first;
    final loan = offer.quote(offer.minimumAmount, 2, 1);
    final owed = p.copyWith(loans: [loan]);
    final paid = engine.settleLoan(owed, loan.id).player;
    expect(paid.xp, Milestone.debtFree.xp);
    expect(engine.settleLoan(paid, loan.id).player.xp, paid.xp);
    final partial = engine.settleLoan(
        owed.copyWith(education: const Education(debt: 200)), loan.id);
    expect(partial.player.milestones.unlocked, isEmpty);
    const promotion = TierPromotionOffer(
        HouseholdTier.B40, CareerPath.service, CareerLevel.experienced, 5000);
    final eligible = p.copyWith(tierPromotionOffer: promotion);
    expect(engine.respondToPromotion(eligible, promotion, accept: false).xp, 0);
    final promoted =
        engine.respondToPromotion(eligible, promotion, accept: true);
    expect(promoted.xp, Milestone.promotion.xp);
    const second = TierPromotionOffer(
        HouseholdTier.B40, CareerPath.service, CareerLevel.advanced, 7000);
    expect(
        engine
            .respondToPromotion(
                reload(promoted).copyWith(tierPromotionOffer: second), second,
                accept: true)
            .xp,
        promoted.xp);
    final looking = p.copyWith(
        employment: const Employment(
            seekingWork: true,
            recentMonths: [HiringMonth(100, controlledSpending: true)]));
    final hired =
        engine.applyForJob(looking, CareerPath.service, correctAnswers: 2);
    expect(hired.hired, isTrue);
    expect(hired.player.xp, Milestone.recovery.xp);
  });
  test('closing stress, savings and the event decide month-end goals', () {
    final p = covered(adult()).copyWith(quests: [
      for (final id in ['calm_month', 'save10', 'emergency'])
        Quest(id: id, title: id, description: '', target: 1, rewardXp: 40)
    ]);
    expect(engine.endMonth(p, resolvedEvent: quiet).result.questsCompleted, 3);
    expect(
        engine
            .endMonth(p,
                resolvedEvent:
                    const LifeEvent('Repair', 'Repair', 1200, 'tools'))
            .result
            .questsCompleted,
        0);
    final low = p.copyWith(wellbeing: const HouseholdWellbeing(stress: 0));
    expect(engine.endMonth(low, resolvedEvent: quiet).result.unfinishedQuests,
        ['calm_month']);
  });

  test('workload survives a stress-relieving event in a poor month', () {
    const relief = LifeEvent('Rest', 'A break', 0, 'park',
        wellbeing: (health: 0, stress: -6, joy: 0));
    final solo = adult();
    final two = engine.setPartTime(solo, PartTimeJob.event);
    final base = engine.endMonth(solo, resolvedEvent: relief);
    final extra = engine.endMonth(two, resolvedEvent: relief);
    expect(base.player.wellbeing.stress, 32);
    expect(extra.player.wellbeing.stress, 36);
  });
}
