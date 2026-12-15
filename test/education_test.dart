import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/screens/education_screen.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

class FundingRandom implements Random {
  FundingRandom(this.decisions);
  final List<double> decisions;
  @override
  double nextDouble() => decisions.removeAt(0);
  @override
  int nextInt(int max) => 0;
  @override
  bool nextBool() => false;
}

class EducationController extends Fake implements GameController {
  EducationController(this.player);

  @override
  PlayerState? player;

  @override
  void choosePath(LifePath path,
      {CareerPath? career,
      PartTimeJob? studyJob,
      bool privateInstitution = false,
      bool parents = false,
      bool scholarship = false,
      bool ptptn = false}) {
    player = GameEngine(random: FundingRandom([0, 0, 0])).choosePath(
        player!, path,
        career: career,
        privateInstitution: privateInstitution,
        parents: parents,
        scholarship: scholarship,
        ptptn: ptptn);
    if (studyJob != null && player!.education.fullTimeStudent) player = GameEngine().setPartTime(player!, studyJob);
  }
}

void main() {
  final engine = GameEngine(random: Random(42));
  PlayerState decision() => engine
      .createPlayer('Student', 17, HouseholdTier.M40)
      .copyWith(age: 18, education: const Education(path: LifePath.deciding));

  test(
      'working student pays once, draws savings and receives reimbursement after pausing',
      () {
    final worker = engine
        .createPlayer('Worker', 30, HouseholdTier.M40)
        .copyWith(
            monthlyIncome: 4000, education: const Education(epfBalance: 100));
    final enrolled = GameEngine(random: FundingRandom([0, 0, 0]))
        .startAdultStudy(worker, LifePath.degree,
            privateInstitution: true,
            requestEpf: true,
            employer: EmployerAid.reimbursement,
            requestLoan: true);
    final plan = enrolled.education;
    expect(enrolled.monthlyIncome, 4000);
    expect(plan.employerShare(30), 533.34);
    expect(plan.withdrawal(30), 100);
    expect(plan.borrowing(30), closeTo(433.33, .001));
    expect(plan.payable(30), 533.34);
    final first = engine.endMonth(enrolled);
    expect(first.result.actualExpenses['Tuition'], 533.34);
    expect(first.player.education.epfBalance, 120);
    expect(first.player.education.debt, 433.33);
    expect(first.player.education.refundDue, 533.34);
    final restored = PlayerState.fromJson(first.player.toJson());
    final paused =
        restored.copyWith(education: restored.education.copyWith(paused: true));
    final next = engine.endMonth(paused);
    expect(next.player.education.refundDue, 0);
    expect(next.player.education.monthsStudied, 1);
    expect(next.player.education.debt, 283.33);
    expect(next.result.actualExpenses.containsKey('Tuition'), isFalse);
    expect(
        next.result.balanceChange,
        closeTo(
            paused.monthlyIncome + 533.34 - next.result.event.cost - 150, .001));
    final resumed = next.player
        .copyWith(education: next.player.education.copyWith(paused: false));
    expect(engine.endMonth(resumed).player.education.monthsStudied, 2);
    expect(resumed.education.employer, EmployerAid.reimbursement);
    expect(
        engine.startAdultStudy(resumed, LifePath.degree,
            privateInstitution: false,
            requestEpf: false,
            employer: EmployerAid.none,
            requestLoan: false),
        same(resumed));
  });

  test(
      'masters requires a degree, excludes private PTPTN, and preserves employment at graduation',
      () {
    final worker = engine.createPlayer('Worker', 30, HouseholdTier.B40);
    PlayerState apply(PlayerState applicant) =>
        GameEngine(random: FundingRandom([0])).startAdultStudy(
            applicant, LifePath.masters,
            privateInstitution: true,
            requestEpf: false,
            employer: EmployerAid.sponsorship,
            requestLoan: true);
    expect(apply(worker), same(worker));
    final undergraduate = engine.startAdultStudy(worker, LifePath.degree,
        privateInstitution: false,
        requestEpf: false,
        employer: EmployerAid.none,
        requestLoan: false);
    final finalMonth = undergraduate.copyWith(
        education: undergraduate.education.copyWith(monthsStudied: 35));
    expect(apply(finalMonth), same(finalMonth));
    final degreeResult = engine.endMonth(finalMonth);
    expect(degreeResult.result.graduated, isTrue);
    final graduate = degreeResult.player;
    expect(graduate.education.credential, LifePath.degree);
    final enrolled = apply(graduate);
    expect(enrolled.education.ptptn, isFalse);
    expect(enrolled.education.epfApproved, isFalse);
    expect(enrolled.education.payable(30), 437.50);
    final outcome = engine.endMonth(enrolled.copyWith(
        education: enrolled.education.copyWith(monthsStudied: 23)));
    expect(outcome.player.education.path, LifePath.working);
    expect(outcome.player.education.credential, LifePath.masters);
    expect(outcome.result.graduated, isTrue);
    expect(outcome.result.newMilestones, isNot(contains(Milestone.graduate)));
    expect(engine.endMonth(outcome.player).result.graduated, isFalse);
    expect(outcome.player.careerPath, worker.careerPath);
    expect(outcome.player.careerProgress, isNotEmpty);
  });

  testWidgets('enrolment allows scholarship and PTPTN together',
      (tester) async {
    final controller = EducationController(decision());
    await tester.pumpWidget(
        MaterialApp(home: EducationChoiceScreen(controller: controller)));
    for (final label in [
      'University degree',
      'Apply for a scholarship',
      'Apply for simulated PTPTN',
      'Enrol and see funding decisions'
    ]) {
      final target = find.text(label);
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    final plan = controller.player!.education;
    expect(plan.path, LifePath.degree);
    expect(plan.award(18), 132.50);
    expect(plan.borrowing(18), 132.50);
  });

  testWidgets('adult study options remain usable on a narrow Malay layout',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = EducationController(
      engine.createPlayer('Worker', 30, HouseholdTier.B40).copyWith(
            education: const Education(credential: LifePath.degree),
          ),
    );
    final strings = lookupAppLocalizations(const Locale('ms'));
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('ms'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData.dark(),
      builder: (context, child) => MediaQuery(
        data:
            MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.3)),
        child: child!,
      ),
      home: AdultStudyScreen(controller: controller),
    ));

    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    CheckboxListTile loanTile() => tester.widget<CheckboxListTile>(
          find.widgetWithText(CheckboxListTile, strings.adultStudyPtptn),
        );

    await tap(find.text(strings.adultMastersDegree));
    expect(find.text(strings.adultStudyMonths(18)), findsOneWidget);
    expect(find.text('RM 592.22'), findsOneWidget);
    await tap(find.text(strings.adultStudyPtptn));
    expect(loanTile().value, isTrue);

    await tap(find.text(strings.adultStudyPrivate));
    expect(find.text('RM 875.00'), findsOneWidget);
    expect(find.text(strings.adultStudyLoanMastersLimit), findsOneWidget);
    expect(loanTile().onChanged, isNull);
    expect(loanTile().value, isFalse);

    await tap(find.byTooltip(strings.adultStudyRulesTitle));
    expect(find.byType(AlertDialog), findsOneWidget);
    await tap(find.text(strings.closeCareerPopup));
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('birthday after twelve months survives reload and gates study or work',
      () {
    var p = engine.createPlayer('Student', 17, HouseholdTier.M40);
    for (var i = 0; i < 11; i++) {
      p = engine.endMonth(p).player;
      expect(p.age, 17);
    }
    final next = engine.endMonth(PlayerState.fromJson(p.toJson())).player;
    expect(next.age, 18);
    expect(next.education.needsChoice, isTrue);
    expect(() => engine.endMonth(next), throwsStateError);
    final worker =
        engine.choosePath(next, LifePath.working, career: CareerPath.service);
    expect(worker.education.needsChoice, isFalse);
    expect(worker.monthlyIncome, greaterThan(0));
    expect(engine.endMonth(worker).player.month, 14);
  });

  test('school fees follow stage and sector and family covers school tuition',
      () {
    const private = Education(privateInstitution: true);
    for (final age in [4, 6, 7, 12, 13, 17]) {
      expect(private.monthlyFee(age), greaterThan(0));
      expect(private.payable(age), 0);
      expect(const Education().monthlyFee(age), 0);
    }
    expect(private.stage(6), 'Kindergarten');
    expect(private.stage(7), 'Primary school');
    expect(private.stage(13), 'Secondary school');
  });

  test('scholarship and PTPTN coexist and decisions persist until graduation',
      () {
    final chooser = GameEngine(random: FundingRandom([.99, .01, .01]));
    var p = chooser.choosePath(decision(), LifePath.diploma,
        privateInstitution: true,
        parents: true,
        scholarship: true,
        ptptn: true);
    p = PlayerState.fromJson(p.toJson());
    expect(p.education.parentsPay, isFalse);
    expect(p.education.award(18), 416.67);
    expect(p.education.borrowing(18), closeTo(416.66, .001));
    expect(p.education.payable(18), 0);
    expect(chooser.choosePath(p, LifePath.degree), same(p));
    for (var i = 0; i < 24; i++) {
      p = engine.endMonth(p).player;
    }
    expect(p.education.path, LifePath.graduated);
    expect(p.education.debt, 9999.88);
    expect(p.careerProgress, isEmpty);
    final worker =
        engine.choosePath(p, LifePath.working, career: CareerPath.service);
    final month = engine.endMonth(worker);
    expect(month.result.actualExpenses['PTPTN repayment'], 150);
    expect(month.player.education.debt, 9849.88);
  });

  test(
      'family support prevents excess borrowing and rejected funding leaves tuition due',
      () {
    for (final approve in [true, false]) {
      final rng = GameEngine(
          random: FundingRandom(
              List.filled(3, approve ? 0.0 : .99, growable: true)));
      final p = rng.choosePath(decision(), LifePath.degree,
          privateInstitution: true,
          parents: true,
          scholarship: true,
          ptptn: true);
      expect(p.education.borrowing(18), 0);
      expect(p.education.payable(18), approve ? 0 : 1066.67);
      final result = engine.endMonth(p).result;
      expect(result.actualExpenses['Tuition'] ?? 0, approve ? 0 : 1066.67);
    }
  });

  test('new study fees total exactly and legacy student terms survive reload', () {
    for (final (course, private, total, months) in [
      (LifePath.diploma, false, 1200, 36),
      (LifePath.diploma, true, 20000, 24),
      (LifePath.degree, false, 9540, 36),
      (LifePath.degree, true, 38400, 36),
      (LifePath.masters, false, 10660, 18),
      (LifePath.masters, true, 21000, 24),
    ]) {
      final terms = EducationTerms.forRoute(course, private)!;
      expect(terms.months, months);
      expect(terms.total, total);
      var paidCents = 0;
      for (var month = 0; month < months; month++) {
        paidCents += (terms.paymentFor(month) * 100).round();
      }
      expect(paidCents, total * 100);
    }
    final legacy = Education.fromJson({
      'path': 'diploma',
      'private': false,
      'months': 23,
    });
    expect(legacy.duration, 24);
    expect(legacy.monthlyFee(18), 100);
    expect(Education.fromJson(legacy.toJson()).monthlyFee(18), 100);
  });

  test('a work-study diploma preserves a previously earned bachelor’s degree', () {
    final worker = engine.createPlayer('Worker', 30, HouseholdTier.B40).copyWith(
      education: const Education(credential: LifePath.degree),
    );
    final enrolled = engine.startAdultStudy(worker, LifePath.diploma,
        privateInstitution: false,
        requestEpf: false,
        employer: EmployerAid.none,
        requestLoan: false);
    expect(enrolled.education.monthlyFee(30), 33.33);
    final restored = PlayerState.fromJson(enrolled.copyWith(
      education: enrolled.education.copyWith(monthsStudied: 35),
    ).toJson());
    final result = engine.endMonth(restored);
    expect(result.result.actualExpenses['Tuition'], 33.45);
    expect(result.player.education.path, LifePath.working);
    expect(result.player.education.credential, LifePath.degree);
    expect(result.player.education.canPursueMasters, isTrue);
  });
}
