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
        {'ringgitSavvy.lastReleaseSeen': '6.2'});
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
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text(s.releaseStress), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
