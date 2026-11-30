import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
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
    expect(plan.employerShare(30), 550);
    expect(plan.withdrawal(30), 100);
    expect(plan.borrowing(30), 450);
    expect(plan.payable(30), 550);
    final first = engine.endMonth(enrolled);
    expect(first.result.actualExpenses['Tuition'], 550);
    expect(first.player.education.epfBalance, 120);
    expect(first.player.education.debt, 450);
    expect(first.player.education.refundDue, 550);
    final restored = PlayerState.fromJson(first.player.toJson());
    final paused =
        restored.copyWith(education: restored.education.copyWith(paused: true));
    final next = engine.endMonth(paused);
    expect(next.player.education.refundDue, 0);
    expect(next.player.education.monthsStudied, 1);
    expect(next.player.education.debt, 300);
    expect(next.result.actualExpenses.containsKey('Tuition'), isFalse);
    expect(
        next.result.balanceChange,
        closeTo(
            paused.monthlyIncome + 550 - next.result.event.cost - 150, .001));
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
    final graduate = engine.endMonth(finalMonth).player;
    expect(graduate.education.credential, LifePath.degree);
    final enrolled = apply(graduate);
    expect(enrolled.education.ptptn, isFalse);
    expect(enrolled.education.epfApproved, isFalse);
    expect(enrolled.education.payable(30), 750);
    final outcome = engine.endMonth(enrolled.copyWith(
        education: enrolled.education.copyWith(monthsStudied: 23)));
    expect(outcome.player.education.path, LifePath.working);
    expect(outcome.player.education.credential, LifePath.masters);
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
    expect(plan.award(18), 125);
    expect(plan.borrowing(18), 125);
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
    expect(p.education.award(18), 400);
    expect(p.education.borrowing(18), 400);
    expect(p.education.payable(18), 0);
    expect(chooser.choosePath(p, LifePath.degree), same(p));
    for (var i = 0; i < 24; i++) {
      p = engine.endMonth(p).player;
    }
    expect(p.education.path, LifePath.graduated);
    expect(p.education.debt, 9600);
    expect(p.careerProgress, isEmpty);
    final worker =
        engine.choosePath(p, LifePath.working, career: CareerPath.service);
    final month = engine.endMonth(worker);
    expect(month.result.actualExpenses['PTPTN repayment'], 150);
    expect(month.player.education.debt, 9450);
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
      expect(p.education.payable(18), approve ? 0 : 1100);
      final result = engine.endMonth(p).result;
      expect(result.actualExpenses['Tuition'] ?? 0, approve ? 0 : 1100);
    }
  });
}
