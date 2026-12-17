import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/screens/release_notes.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  Widget app({bool ready = true, String lang = 'en'}) => MaterialApp(
      locale: Locale(lang),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: lang == 'ms' ? ThemeData.dark() : ThemeData.light(),
      builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(lang == 'ms' ? 1.3 : 1)),
          child: child!),
      home:
          ReleaseGate(ready: ready, child: const Scaffold(body: Text('Home'))));

  for (final lang in ['en', 'ms']) {
    testWidgets('archive groups README releases with dates in $lang',
        (tester) async {
      final locale = Locale(lang);
      final s = lookupAppLocalizations(locale);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('ringgitSavvy.lastReleaseSeen', releaseVersion);
      await tester.binding.setSurfaceSize(Size(lang == 'ms' ? 320 : 1024, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(app(lang: lang));
      await tester.pumpAndSettle();
      openReleaseNotes(tester.element(find.text('Home')));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text(s.releaseRecent), 150,
          scrollable: find.byType(Scrollable).first);
      expect(find.text(s.releaseRecent), findsOneWidget);
      final archive = find.text(s.releaseArchive);
      await tester.scrollUntilVisible(archive, 150,
          scrollable: find.byType(Scrollable).first);
      Future<void> toggle(Finder tile) async {
        await tester.ensureVisible(tile);
        await tester.pumpAndSettle();
        await tester.tap(tile);
        await tester.pumpAndSettle();
      }

      expect(find.text(s.releaseQuestsBody), findsNothing);
      await toggle(archive);
      for (final topic in [
        s.archiveMoney,
        s.archiveHousehold,
        s.archiveHome,
        s.archiveTown,
        s.releaseQuests
      ]) {
        expect(find.text(topic), findsOneWidget);
      }
      final material = MaterialLocalizations.of(tester.element(archive));
      for (final (series, versions, body, day) in [
        (
          '5.x',
          ['5.6', '5.5', '5.4', '5.3', '5.2', '5.1'],
          s.releasePricesBody,
          16
        ),
        ('4.x', ['4.0C', '4.0B', '4.0A'], s.releaseBudgetBody, 15),
        ('3.x', ['3.1', '3.0'], s.releaseSceneBody, 15),
        ('2.x', ['2.1 + 2.3', '2.0'], s.releaseShopsBody, 15),
        ('1.x', ['1.0'], s.releaseQuestsBody, 14),
      ]) {
        final tile = find.text('${s.releaseVersion} $series');
        await toggle(tile);
        for (final v in versions) {
          expect(find.textContaining('$v · '), findsOneWidget);
        }
        expect(find.textContaining('2.2 · '), findsNothing);
        expect(find.textContaining('4.0D · '), findsNothing);
        expect(find.text(material.formatFullDate(DateTime(2026, 12, day))),
            findsWidgets);
        await tester.ensureVisible(find.text(body));
        await tester.pumpAndSettle();
        expect(find.text(body).hitTestable(), findsOneWidget);
        await toggle(tile);
        expect(find.text(body), findsNothing);
      }
      await toggle(archive);
      expect(find.text('${s.releaseVersion} 1.x'), findsNothing);
      expect(prefs.getString('ringgitSavvy.lastReleaseSeen'), releaseVersion);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('waits for Home and remembers dismissal across remounts',
      (tester) async {
    await tester.pumpWidget(app(ready: false));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    await tester.ensureVisible(find.text('Got it'));
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app(lang: 'ms'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('old version opens a scrollable Malay announcement and history',
      (tester) async {
    SharedPreferences.setMockInitialValues(
        {'ringgitSavvy.lastReleaseSeen': '6.3'});
    await tester.binding.setSurfaceSize(const Size(320, 610));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final s = lookupAppLocalizations(const Locale('ms'));
    await tester.pumpWidget(app(lang: 'ms'));
    await tester.pumpAndSettle();
    expect(find.text(s.releaseTitle), findsOneWidget);
    await tester.ensureVisible(find.text(s.releaseAll));
    await tester.tap(find.text(s.releaseAll));
    await tester.pumpAndSettle();
    expect(find.byType(ReleaseNotesScreen), findsOneWidget);
    final tile = find.textContaining('6.2');
    await tester.scrollUntilVisible(tile, 160,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text(s.releaseStress), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
