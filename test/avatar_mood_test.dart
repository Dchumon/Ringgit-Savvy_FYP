import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/avatar_mood.dart';
import 'package:rumah_ku_game/src/avatars.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/widgets/household_wellbeing.dart';
import 'package:rumah_ku_game/src/widgets/month_recap.dart';
import 'package:rumah_ku_game/src/widgets/mood_portrait.dart';

MonthResult month({
  EmploymentNotice? notice,
  bool graduated = false,
  bool unlocked = false,
  double net = 100,
}) =>
    MonthResult(
      score: 70,
      xpGained: 0,
      questsCompleted: 0,
      event: const LifeEvent('Test', 'Test', 0, 'star'),
      actualExpenses: const {},
      balanceChange: net,
      assetPayments: 0,
      tierMessage: null,
      employmentNotice: notice,
      graduated: graduated,
      newMilestones: unlocked ? const [Milestone.balanced] : const [],
    );

void main() {
  const base = HouseholdWellbeing();

  test('the wellbeing portrait follows XP, Stress and Balanced Life thresholds',
      () {
    expect(AvatarMood.fromWellbeing(base), AvatarMood.steady);
    expect(
        AvatarMood.fromWellbeing(
            const HouseholdWellbeing(health: 60, joy: 60, stress: 40)),
        AvatarMood.cheerful);
    expect(
        AvatarMood.fromWellbeing(const HouseholdWellbeing(stress: 41, joy: 60)),
        AvatarMood.steady);
    expect(
        AvatarMood.fromWellbeing(const HouseholdWellbeing(stress: 60, joy: 80)),
        AvatarMood.cheerful);
    expect(
        AvatarMood.fromWellbeing(const HouseholdWellbeing(health: 20, joy: 90)),
        AvatarMood.tired);
    expect(
        AvatarMood.fromWellbeing(const HouseholdWellbeing(stress: 80, joy: 90)),
        AvatarMood.worried);
    expect(AvatarMood.fromWellbeing(const HouseholdWellbeing(joy: 20)),
        AvatarMood.low);
    expect(
        AvatarMood.fromWellbeing(
            const HouseholdWellbeing(health: 21, joy: 21, stress: 79)),
        AvatarMood.steady);
    expect(
        AvatarMood.fromWellbeing(
            const HouseholdWellbeing(health: 20, stress: 100)),
        AvatarMood.worried);
    expect(
        AvatarMood.fromWellbeing(const HouseholdWellbeing(joy: 0, stress: 81)),
        AvatarMood.low);
  });

  test('a dismissal takes precedence over a simultaneous graduation or badge',
      () {
    final result = month(
        notice: EmploymentNotice.dismissed, graduated: true, unlocked: true);
    expect(AvatarMood.forRecap(result, base), AvatarMood.disappointed);
    expect(AvatarMood.forRecap(month(graduated: true, unlocked: true), base),
        AvatarMood.proud);
    expect(
        AvatarMood.forRecap(
            month(notice: EmploymentNotice.warning, unlocked: true), base),
        AvatarMood.worried);
    expect(AvatarMood.forRecap(month(unlocked: true), base),
        AvatarMood.celebrating);
    expect(AvatarMood.fromWellbeing(base), AvatarMood.steady);
  });

  test('a difficult month and poor wellbeing temper the reaction to results',
      () {
    expect(AvatarMood.forRecap(month(), base), AvatarMood.cheerful);
    expect(AvatarMood.forRecap(month(net: -1), base), AvatarMood.worried);
    expect(AvatarMood.forRecap(month(), const HouseholdWellbeing(health: 8)),
        AvatarMood.tired);
    expect(AvatarMood.forRecap(month(), const HouseholdWellbeing(stress: 84)),
        AvatarMood.worried);
  });

  testWidgets('new scores update the Malay wellbeing guide and avatar in place',
      (tester) async {
    Widget guide(HouseholdWellbeing w) => MaterialApp(
          locale: const Locale('ms'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
              body: SingleChildScrollView(
                  child: SizedBox(
                      width: 288,
                      child: HouseholdWellbeingPanel(
                        avatarId: 'indigenous_female',
                        wellbeing: w,
                      )))),
        );
    await tester.pumpWidget(guide(const HouseholdWellbeing(stress: 84)));
    await tester.pumpAndSettle();
    expect(find.text('Risau'), findsOneWidget);
    expect(tester.widget<MoodPortrait>(find.byType(MoodPortrait)).mood,
        AvatarMood.worried);
    await tester.pumpWidget(guide(const HouseholdWellbeing(joy: 86)));
    await tester.pumpAndSettle();
    expect(find.text('Ceria'), findsOneWidget);
    expect(find.text('Risau'), findsNothing);
    expect(tester.widget<MoodPortrait>(find.byType(MoodPortrait)).id,
        'indigenous_female');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a narrow recap keeps the chosen avatar and shows graduation',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: MediaQuery(
      data: const MediaQueryData(
          size: Size(320, 640), textScaler: TextScaler.linear(1.6)),
      child: SingleChildScrollView(
          child: SizedBox(
              width: 280,
              child: RecapHeader(
                avatarId: 'chinese_male',
                wellbeing: base,
                result: month(graduated: true),
              ))),
    ))));
    await tester.pumpAndSettle();
    expect(find.text('You graduated!'), findsOneWidget);
    final avatar = tester.widget<MoodPortrait>(find.byType(MoodPortrait));
    expect(avatar.id, 'chinese_male');
    expect(avatar.mood, AvatarMood.proud);
    expect(tester.takeException(), isNull);
  });

  testWidgets('all eight portraits support every mood without motion',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: Wrap(children: [
        for (final avatar in GameAvatar.all)
          for (final mood in AvatarMood.values)
            MoodPortrait(id: avatar.id, mood: mood, size: 48)
      ]),
    ))));
    final images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect(images, hasLength(8 * AvatarMood.values.length));
    final context = tester.element(find.byType(Scaffold));
    await tester.runAsync(() => Future.wait(
        images.map((image) => precacheImage(image.image, context))));
    await tester.pump();
    expect(find.byType(TweenAnimationBuilder<double>),
        findsNWidgets(images.length));
    expect(tester.binding.transientCallbackCount, 0);
    expect(tester.takeException(), isNull);
  });
}
