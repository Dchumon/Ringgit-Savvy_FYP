import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/glossary.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/screens/glossary_screen.dart';

Widget host(Widget child, String language) => MaterialApp(
      locale: Locale(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

void main() {
  for (final language in ['en', 'ms']) {
    test('$language financial terms support both languages and acronyms', () {
      final entries = glossaryEntries(lookupAppLocalizations(Locale(language)));
      for (final (term, query) in [
        (GlossaryTerm.sst, 'SST'),
        (GlossaryTerm.pcb, 'PCB'),
        (GlossaryTerm.socso, 'PERKESO'),
        (GlossaryTerm.eis, 'EIS'),
        (GlossaryTerm.insurance, 'insurans'),
        (GlossaryTerm.insurance, 'premium'),
      ]) {
        expect(
            entries.singleWhere((e) => e.term == term).matches(query), isTrue);
      }
    });

    testWidgets('$language search, empty state and clear on mobile',
        (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(host(const GlossaryScreen(), language));
      await tester.enterText(find.byType(TextField), '  ePf  ');
      await tester.pumpAndSettle();
      expect(find.text('KWSP / EPF'), findsOneWidget);
      expect(find.text('PTPTN'), findsNothing);
      await tester.tap(find.text('KWSP / EPF'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await tester.tap(find.text(language == 'en' ? 'Close' : 'Tutup'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('  ePf  '), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'zzzzzz');
      await tester.pumpAndSettle();
      expect(find.byType(ListTile), findsNothing);
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pumpAndSettle();
      expect(find.text('PTPTN'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('contextual help preserves funding choice with large text',
      (tester) async {
    var selected = false;
    await tester.pumpWidget(host(
        StatefulBuilder(
            builder: (context, setState) => Scaffold(
                  body: MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(textScaler: const TextScaler.linear(2)),
                    child: CheckboxListTile(
                      title: const GlossaryLabel('PTPTN', GlossaryTerm.ptptn),
                      value: selected,
                      onChanged: (value) => setState(() => selected = value!),
                    ),
                  ),
                )),
        'en'));
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(selected, isTrue);
    await tester.tap(find.byType(GlossaryInfoButton));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(selected, isTrue);
    expect(tester.takeException(), isNull);
  });
}
