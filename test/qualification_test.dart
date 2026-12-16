import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/screens/career_picker.dart';

void main() {
  final engine = GameEngine();
  const tech = CareerPath.technical;
  PlayerState worker(LifePath? credential) =>
      engine.createPlayer('Alex', 28, HouseholdTier.M40).copyWith(
          careerPath: tech,
          education: Education(
              credential: credential,
              credentialField:
                  credential?.hasField == true ? StudyField.computing : null));
  test('only completed qualifications give points and field matches', () {
    for (final (route, points) in [
      (null, 0),
      (LifePath.foundation, 5),
      (LifePath.aLevels, 5),
      (LifePath.diploma, 10),
      (LifePath.degree, 15),
      (LifePath.masters, 20)
    ]) {
      final p = worker(route);
      expect(p.qualificationBonus(tech), points);
      expect(p.fieldBonus(tech), points >= 10 ? 10 : 0);
      expect(p.fieldBonus(CareerPath.business), 0);
    }
    expect(
        worker(null)
            .copyWith(
                education: const Education(
                    path: LifePath.degree, field: StudyField.computing))
            .levelFor(tech),
        CareerLevel.entry);
  });
  test(
      'lead eligibility needs 36 paid months in the matching career and survives reload',
      () {
    for (final months in [35, 36]) {
      final p = worker(LifePath.masters).copyWith(
          careerProgress: {'technical': CareerProgress(completedJobs: months)});
      final saved = PlayerState.fromJson(p.toJson());
      expect(saved.levelFor(tech),
          months == 36 ? CareerLevel.lead : CareerLevel.advanced);
      expect(saved.qualificationBonus(tech), months == 36 ? 25 : 20);
      expect(saved.levelFor(CareerPath.service), CareerLevel.advanced);
    }
  });
  test(
      'a degree unlocks a higher job in the same career but cannot bypass interview',
      () {
    final p = worker(LifePath.degree).copyWith(
        employment: const Employment(
            recentMonths: [HiringMonth(100, controlledSpending: true)]));
    expect(p.interviewChance(tech, 2), 100);
    final failed = engine.applyForJob(p, tech, correctAnswers: 1);
    expect(failed.hired, false);
    expect(
        failed.player.employment.reapplyMonths[p.roleFor(tech)], p.month + 4);
    final hired = engine.applyForJob(p, tech, correctAnswers: 2);
    expect(hired.hired, true);
    expect(hired.player.careerLevel, CareerLevel.experienced);
  });
  for (final lang in ['en', 'ms']) {
    testWidgets('expand the career outlook in $lang', (tester) async {
      await tester.binding.setSurfaceSize(Size(lang == 'ms' ? 320 : 1024, 650));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final locale = Locale(lang);
      final s = lookupAppLocalizations(locale);
      await tester.pumpWidget(MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: SingleChildScrollView(
                  child: CareerOutlook(
                      player: worker(null),
                      plan: const Education(
                          path: LifePath.masters,
                          field: StudyField.computing))))));
      await tester.tap(find.text(s.careerAfter));
      await tester.pumpAndSettle();
      expect(find.text(s.careerPoints), findsOneWidget);
      expect(find.byType(CareerPayPreview), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });
  }
}
