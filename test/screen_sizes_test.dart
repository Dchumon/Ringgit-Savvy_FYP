import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/screens/history_screen.dart';
import 'package:rumah_ku_game/src/screens/settings_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  for (final width in [320, 390, 430, 768, 1024, 1366, 1920]) {
    testWidgets('household tabs and long history at $width in both languages',
        (tester) async {
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      for (final suffix in ['.global', '.global/events', '']) {
        messenger.setMockMethodCallHandler(
            MethodChannel('xyz.luan/audioplayers$suffix'), (call) async {
          if (call.method == 'create') {
            final id = (call.arguments as Map)['playerId'];
            messenger.setMockMethodCallHandler(
                MethodChannel('xyz.luan/audioplayers/events/$id'),
                (_) async => null);
          }
          return null;
        });
      }
      final c = GameController(GameRepository(supabaseEnabled: false))
        ..guestMode = true;
      addTearDown(c.dispose);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize =
          Size(width.toDouble(), width == 320 ? 660 : 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final player = c.engine
          .createPlayer('Keluarga Amirah', 31, HouseholdTier.M40)
          .copyWith(
              month: 120,
              bankBalance: 120567.82,
              monthlyIncome: 5698.12,
              assets: [
            for (final i in ShopScreenState.catalog)
              if ({'used_compact_car', 'kampung_home'}.contains(i.id))
                OwnedAsset.fullyPaid(i)
          ]).withCover(Cover.values.toSet());
      c.player = player;
      c.spendingHistory = List.generate(
          120,
          (i) => SpendingMonth(
                  month: 120 - i,
                  income: 4567,
                  score: 85,
                  balanceChange: 2325,
                  eventTitle: 'Car breakdown',
                  expenses: const {
                    'Insurance premiums': 55,
                    'Life event': 187,
                    'Asset payments': 2000
                  }));
      for (final ms in [false, true]) {
        Widget host(Widget child) => MaterialApp(
            locale: Locale(ms ? 'ms' : 'en'),
            theme: ms ? ThemeData.dark() : ThemeData.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(ms ? 1.3 : 1)),
                child: child!),
            home: child);
        for (final tab in [0, 1, 2, 3, 4]) {
          c.setTab(tab);
          await tester.pumpWidget(host(ShellScreen(controller: c)));
          await tester.pumpAndSettle();

          if (tab == 2) {
            final shop = find.byType(ShopScreen);
            final s = appStrings(tester.element(shop));
            await tester.tap(find.byTooltip(s.townDirectory));
            await tester.pumpAndSettle();
            final store = find.text('Ayam Express').last;
            await tester.ensureVisible(store);
            await tester.pumpAndSettle();
            await tester.tap(store);
            await tester.pumpAndSettle();
            expect(find.byKey(const ValueKey('add-chicken_combo')),
                findsOneWidget);
          }
        }
        await tester.pumpWidget(host(HistoryScreen(controller: c)));
        await tester.pumpAndSettle();
        expect(find.byType(ExpansionTile).evaluate().length, lessThan(20));
        await tester.tap(find.byType(ExpansionTile).first);
        await tester.pumpAndSettle();
        await tester.pumpWidget(host(SettingsScreen(controller: c)));
        await tester.pumpAndSettle();

        expect(c.player, same(player));
      }
    });
  }
}
