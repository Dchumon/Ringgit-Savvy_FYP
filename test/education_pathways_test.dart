import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/education_screen.dart';
import 'education_test.dart' show EducationController;

void main() {
  final engine = GameEngine(random: Random(98));
  PlayerState decision() =>
      engine.createPlayer('Student', 18, HouseholdTier.M40).copyWith(
          bankBalance: 100000,
          monthlyIncome: 0,
          education: const Education(path: LifePath.deciding));
  PlayerState reload(PlayerState p) =>
      PlayerState.fromJson(jsonDecode(jsonEncode(p.toJson())));
  PlayerState finish(PlayerState p) {
    final months = p.education.duration;
    final total = p.education.programmeTotal;
    var cents = 0;
    for (var i = 0; i < months; i++) {
      expect(p.education.monthsStudied, i);
      cents += (p.education.monthlyFee(p.age) * 100).round();
      final outcome = engine.endMonth(p,
          resolvedEvent: const LifeEvent('Quiet', '', 0, 'sun'));
      expect(outcome.result.graduated, i == months - 1);
      p = reload(outcome.player);
    }
    expect(cents, (total * 100).round());
    expect(p.education.studying, isFalse);
    return p;
  }

  PlayerState adult(PlayerState p, LifePath course,
          {StudyField field = StudyField.computing, bool private = false}) =>
      engine.startAdultStudy(p, course,
          field: field,
          privateInstitution: private,
          requestEpf: true,
          employer: EmployerAid.none,
          requestLoan: true);

  test(
      'entry rules apply to both routes and cannot be bypassed through the engine',
      () {
    final p = decision();
    final worker =
        engine.choosePath(p, LifePath.working, career: CareerPath.technical);
    for (final path in [LifePath.degree, LifePath.masters, LifePath.aLevels]) {
      expect(engine.choosePath(p, path), same(p));
      expect(adult(worker, path), same(worker));
    }
    final prep = adult(worker, LifePath.aLevels, private: true);
    expect(prep.education.duration, 18);
    expect(prep.education.applications, isEmpty);
    expect(prep.monthlyIncome, worker.monthlyIncome);
    expect(prep.workloadStress, 2);
    final legacy = worker.copyWith(
        education: const Education(credential: LifePath.diploma));
    expect(adult(legacy, LifePath.degree).education.duration, 36);
  });

  for (final route in [LifePath.foundation, LifePath.aLevels]) {
    test('$route unlocks work, diploma or degree after completion', () {
      final p = engine.choosePath(decision(), route,
          privateInstitution: route.privateOnly, ptptn: true);
      expect(p.education.applications, isEmpty);
      expect(p.education.duration, route == LifePath.foundation ? 12 : 18);
      final g = finish(p);
      expect(g.education.credential, route);
      expect(g.education.needsChoice, isTrue);
      expect(engine.choosePath(g, LifePath.diploma).education.duration, 36);
      final worker =
          engine.choosePath(g, LifePath.working, career: CareerPath.business);
      expect(adult(worker, LifePath.degree).education.studying, isTrue);
      final degree =
          engine.choosePath(g, LifePath.degree, field: StudyField.engineering);
      expect(degree.education.programmeTotal, 11200);
      final graduate = finish(degree);
      expect(graduate.education.credential, LifePath.degree);
      expect(graduate.education.credentialField, StudyField.engineering);
      final hired = engine.choosePath(graduate, LifePath.working,
          career: CareerPath.technical);
      expect(adult(hired, LifePath.masters).education.path, LifePath.masters);
    });
  }

  test(
      'matching credit, different field, repayment and withdrawal after a diploma',
      () {
    final p = engine.choosePath(decision(), LifePath.diploma,
        privateInstitution: true, field: StudyField.computing);
    final g = finish(p);
    expect(g.education.credentialField, StudyField.computing);
    final degree = reload(engine.choosePath(g, LifePath.degree,
        privateInstitution: true, field: StudyField.computing));
    expect(degree.education.duration, 24);
    expect(degree.education.programmeTotal, 30000);
    expect(degree.education.field, StudyField.computing);
    expect(degree.education.withdraw().credentialField, StudyField.computing);
    final different =
        engine.choosePath(g, LifePath.degree, field: StudyField.arts);
    expect(different.education.duration, 36);
    expect(different.education.programmeTotal, 8800);
    expect(finish(different).education.credentialField, StudyField.arts);
    final worker =
        engine.choosePath(g, LifePath.working, career: CareerPath.technical);
    expect(adult(worker, LifePath.degree).education.duration, 24);
    expect(
        adult(worker, LifePath.degree, field: StudyField.science)
            .education
            .duration,
        36);
  });

  test('all field and sector quotes reconcile to the sen', () {
    for (final field in StudyField.values) {
      for (final private in [true, false]) {
        for (final course in [
          LifePath.diploma,
          LifePath.degree,
          LifePath.masters
        ]) {
          for (final prior in [
            const Education(),
            Education(credential: LifePath.diploma, credentialField: field)
          ]) {
            final terms = EducationTerms.forRoute(course, private,
                field: field, previous: prior)!;
            var paid = 0;
            for (var m = 0; m < terms.months; m++) {
              paid += (terms.paymentFor(m) * 100).round();
            }
            expect(paid, terms.totalCents);
            expect(terms.paymentFor(terms.months), 0);
          }
        }
      }
    }
  });
  test('loan caps reflect route and field and protect existing loans', () {
    final old = Education.fromJson({
      'path': 'diploma',
      'private': true,
      'workStudy': true,
      'ptptn': true,
      'months': 5,
      'terms': {'months': 24, 'totalCents': 2000000}
    });
    expect(old.monthlyLoanLimit, 566.66);
    expect(old.copyWith(field: StudyField.business).monthlyLoanLimit, 420.83);
    final p = engine.choosePath(decision(), LifePath.foundation,
        privateInstitution: true, ptptn: true);
    expect(p.education.applications, contains('ptptn'));
    expect(p.education.monthlyLoanLimit, 566.66);
    final g = finish(p);
    final degree = engine.choosePath(g, LifePath.degree,
        field: StudyField.engineering, privateInstitution: true);
    expect(degree.education.debt, g.education.debt);
    expect(degree.education.monthlyLoanLimit, 1169.16);
    expect(degree.education.copyWith(field: StudyField.arts).monthlyLoanLimit,
        1133.33);
  });

  testWidgets(
      'diploma graduates can compare transferred and full degree costs before enrolling',
      (tester) async {
    final c = EducationController(finish(engine.choosePath(
        decision(), LifePath.diploma,
        field: StudyField.engineering, privateInstitution: true)));
    final s = lookupAppLocalizations(const Locale('en'));
    await tester
        .pumpWidget(MaterialApp(home: EducationChoiceScreen(controller: c)));
    Future<void> tap(String label) async {
      final item = find.text(label).last;
      await tester.ensureVisible(item);
      await tester.pumpAndSettle();
      await tester.tap(item);
      await tester.pumpAndSettle();
    }

    expect(find.text(s.eduTransfer), findsOneWidget);
    await tap(s.adultStudyPrivate);
    expect(find.text('RM 40,000.00'), findsOneWidget);
    await tap(s.eduEngineering);
    await tap(s.eduScience);
    expect(find.text(s.eduSwitchField), findsOneWidget);
    expect(find.text('RM 48,000.00'), findsOneWidget);
    await tap(s.pathEnrol);
    expect(c.player!.education.field, StudyField.science);
    expect(c.player!.education.credentialField, StudyField.engineering);
    expect(c.player!.education.duration, 36);
  });

  for (final ms in [true, false]) {
    testWidgets('pre-university, locked degree and live field pricing, ms=$ms',
        (tester) async {
      tester.view.physicalSize =
          ms ? const Size(320, 690) : const Size(1280, 850);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final locale = Locale(ms ? 'ms' : 'en');
      final s = lookupAppLocalizations(locale);
      final c = EducationController(decision());
      await tester.pumpWidget(MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(ms ? 1.3 : 1)),
              child: child!),
          home: EducationChoiceScreen(controller: c)));
      Future<void> tap(String text) async {
        final target = find.text(text).last;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      expect(find.text(s.eduDegreeLocked), findsOneWidget);
      await tap(ms ? s.eduPreUShort : s.eduPreU);
      expect(find.text(s.eduFoundation), findsOneWidget);
      await tap(s.eduALevels);
      expect(find.text('RM 18,900.00'), findsOneWidget);
      expect(find.text(s.adultStudyPtptn), findsNothing);
      await tap(s.eduFoundation);
      await tap(s.adultStudyPrivate);
      expect(find.text(s.adultStudyPtptn), findsOneWidget);
      await tap(ms ? s.pathDiploma : s.eduCollegeDiploma);
      await tap(s.eduBusiness);
      await tap(s.eduTech);
      expect(find.text('RM 23,000.00'), findsOneWidget);
      await tap(s.pathEnrol);
      expect(c.player!.education.field, StudyField.computing);
      expect(c.player!.education.programmeTotal, 23000);
      expect(tester.takeException(), isNull);
    });
  }
}
