import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/income_data.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

List<Map<String, dynamic>> incomeRows() => [
      for (var percentile = 1; percentile <= 100; percentile++)
        {
          'date': '2024-01-01',
          'percentile': percentile,
          'income': 1000 + percentile * 100
        },
    ];

class BoundaryRandom implements Random {
  BoundaryRandom({this.last = false});
  final bool last;
  @override
  int nextInt(int max) => last ? max - 1 : 0;
  @override
  double nextDouble() => .5;
  @override
  bool nextBool() => false;
}

class QuietIncomeEngine extends GameEngine {
  QuietIncomeEngine(HouseholdIncomeData data) : super(random: BoundaryRandom(), incomeData: data);
  @override
  LifeEvent rollEvent(PlayerState player) => const LifeEvent('Quiet month', '', 0, 'sparkles');
}

class IncomeRepository extends GameRepository {
  IncomeRepository() : super(supabaseEnabled: false);
  List<Map<String, dynamic>> rows = incomeRows();
  bool fail = false;
  Completer<void>? barrier;
  int incomeLoads = 0;
  User? user;
  PlayerState? saved;

  @override
  User? get currentUser => user;

  @override
  Future<List<Map<String, dynamic>>> loadIncomePercentiles() async {
    incomeLoads++;
    await barrier?.future;
    if (fail) throw StateError('Data unavailable');
    return rows;
  }

  @override
  Future<PlayerState?> initialize() async => saved;

  @override
  Future<List<SpendingMonth>> loadHistory() async => [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final data = HouseholdIncomeData.tryFromRows(incomeRows())!;

  test('income data groups the 40, 40 and 20 percentiles and derives means', () {
    expect(data.surveyYear, 2024);
    expect(data.incomesFor(HouseholdTier.B40).length, 40);
    expect(data.incomesFor(HouseholdTier.M40).length, 40);
    expect(data.incomesFor(HouseholdTier.T20).length, 20);
    expect(data.averageFor(HouseholdTier.B40), 3050);
    expect(data.averageFor(HouseholdTier.M40), 7050);
    expect(data.averageFor(HouseholdTier.T20), 10050);
  });

  test('tier boundaries select only the matching source percentiles', () {
    final first = GameEngine(random: BoundaryRandom(), incomeData: data);
    final last = GameEngine(random: BoundaryRandom(last: true), incomeData: data);
    expect(first.incomeFor(HouseholdTier.B40), 1100);
    expect(last.incomeFor(HouseholdTier.B40), 5000);
    expect(first.incomeFor(HouseholdTier.M40), 5100);
    expect(last.incomeFor(HouseholdTier.M40), 9000);
    expect(first.incomeFor(HouseholdTier.T20), 9100);
    expect(last.incomeFor(HouseholdTier.T20), 11000);
  });

  test('displayed tier means round to sen consistently with the SQL view', () {
    final rows = incomeRows();
    rows[0]['income'] = (rows[0]['income'] as int) + 19;
    final rounded = HouseholdIncomeData.tryFromRows(rows)!;
    expect(rounded.averageFor(HouseholdTier.B40), 3050.48);
  });

  test('DOSM household income scales starting savings while the salary is fixed', () {
    final engine = QuietIncomeEngine(data);
    for (final tier in HouseholdTier.values) {
      final player = engine.createPlayer('Household', 25, tier);
      expect(player.monthlyIncome, 2200);
      expect(player.bankBalance, closeTo(data.incomesFor(tier).first * 2.7, .001));
      final next = engine.endMonth(player.copyWith(highScoreStreak: 0)).player;
      expect(next.monthlyIncome, player.monthlyIncome);
    }
    final promoted = engine.createPlayer('Household', 25, HouseholdTier.B40).copyWith(highScoreStreak: 2, quests: const [], purchaseSpending: const {
      'Groceries': 130,
      'Healthcare': 85,
      'Utilities': 150
    });
    final next = engine.endMonth(promoted).player;
    expect(next.tier, HouseholdTier.M40);
    expect(next.monthlyIncome, promoted.monthlyIncome);
    final restored = PlayerState.fromJson(next.toJson());
    final offer = restored.availablePromotion!;
    expect(offer.occupation, isNot(promoted.occupation));
    expect(offer.tier, HouseholdTier.M40);
    expect(offer.salary, inInclusiveRange(5100, 9000));
    expect(offer.salary, greaterThan(promoted.monthlyIncome));
    final accepted = engine.respondToPromotion(restored, offer, accept: true);
    expect(accepted.monthlyIncome, offer.salary);
    expect(accepted.careerLevel, offer.level);
    expect(accepted.availablePromotion, isNull);
    expect(accepted.bankBalance, restored.bankBalance);
    final declined = engine.respondToPromotion(restored, offer, accept: false);
    expect(declined.monthlyIncome, promoted.monthlyIncome);
    expect(declined.availablePromotion, isNull);
  });

  test('T20 promotion uses the fallback range when survey data is unavailable', () {
    final engine = QuietIncomeEngine(data)..incomeData = null;
    final before = engine.createPlayer('Worker', 25, HouseholdTier.M40).copyWith(
      highScoreStreak: 2,
      quests: const [],
      purchaseSpending: const {'Groceries': 130, 'Healthcare': 85},
    );
    final next = engine.endMonth(before).player;
    expect(next.tier, HouseholdTier.T20);
    expect(next.availablePromotion!.salary, inInclusiveRange(11820, 30000));
    expect(next.availablePromotion!.salary, greaterThan(before.monthlyIncome));
    final highPaid = engine.endMonth(before.copyWith(monthlyIncome: 30000)).player;
    expect(highPaid.tier, HouseholdTier.T20);
    expect(highPaid.availablePromotion, isNull);
    expect(highPaid.monthlyIncome, 30000);
  });

  test('under-18 allowance uses age and tier with DOSM data loaded', () {
    final engine = QuietIncomeEngine(data);
    final player = engine.createPlayer('Teen', 17, HouseholdTier.T20);
    expect(player.monthlyIncome, inInclusiveRange(250, 500));
    expect(engine.endMonth(player).player.monthlyIncome, inInclusiveRange(250, 500));
  });

  for (final entry in {
    HouseholdTier.B40: [40.0, 80.0, 80.0, 160.0],
    HouseholdTier.M40: [60.0, 120.0, 150.0, 300.0],
    HouseholdTier.T20: [100.0, 200.0, 250.0, 500.0],
  }.entries) {
    for (final age in [7, 12, 13, 17]) {
      test('${entry.key.label} age $age allowance at creation and rollover', () {
        final engine = QuietIncomeEngine(data);
        final range = entry.value.sublist(age <= 12 ? 0 : 2);
        final player = engine.createPlayer('Student', age, entry.key);
        expect(player.monthlyIncome, inInclusiveRange(range[0], range[1]));
        expect(player.bankBalance, player.monthlyIncome * 2);
        final next = engine.endMonth(player).player;
        expect(next.monthlyIncome, inInclusiveRange(range[0], range[1]));
      });
    }
  }

  test('fallback ranges remain available when a snapshot is absent', () {
    final engine = GameEngine(random: Random(4));
    expect(engine.incomeFor(HouseholdTier.B40), inInclusiveRange(1800, 5249));
    expect(engine.incomeFor(HouseholdTier.M40), inInclusiveRange(5250, 11819));
    expect(engine.incomeFor(HouseholdTier.T20), inInclusiveRange(11820, 30000));
    expect(engine.incomeSourceDescription, contains('2022'));
    expect(GameEngine(incomeData: data).incomeSourceDescription, contains('2024'));
  });

  test('incomplete, duplicate, mixed-year and invalid data is rejected', () {
    expect(HouseholdIncomeData.tryFromRows([]), isNull);
    expect(HouseholdIncomeData.tryFromRows(incomeRows()..removeLast()), isNull);
    for (final invalidRow in [
      {
        'percentile': 2
      },
      {
        'percentile': 0
      },
      {
        'percentile': 101
      },
      {
        'percentile': 1.5
      },
      {
        'income': null
      },
      {
        'income': 0
      },
      {
        'income': -1
      },
      {
        'income': double.nan
      },
      {
        'income': double.infinity
      },
      {
        'date': '2022-01-01'
      },
      {
        'date': 'invalid'
      },
    ]) {
      final rows = incomeRows();
      rows[0].addAll(invalidRow);
      expect(HouseholdIncomeData.tryFromRows(rows), isNull, reason: '$invalidRow');
    }
    final invalidDates = incomeRows();
    for (final row in invalidDates) {
      row['date'] = 'invalid';
    }
    expect(HouseholdIncomeData.tryFromRows(invalidDates), isNull);
    expect(HouseholdIncomeData.tryFromRows(incomeRows().reversed.toList())!.incomesFor(HouseholdTier.B40).first, 1100);
  });

  group('controller income loading', () {
    late IncomeRepository repository;
    late GameController controller;

    setUp(() {
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers.global'), (_) async => null);
      messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers.global/events'), (_) async => null);
      messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
        if (call.method == 'create') {
          final id = (call.arguments as Map)['playerId'];
          messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
        }
        return null;
      });
      repository = IncomeRepository();
      controller = GameController(repository);
    });

    tearDown(() => controller.dispose());

    test('initialization and creation share a single load and wait for data', () async {
      repository.barrier = Completer<void>();
      final initialization = controller.initialize();
      controller.playAsGuest();
      final creation = controller.createPlayer('Guest household', 25, HouseholdTier.T20);
      expect(controller.player, isNull);
      expect(repository.incomeLoads, 1);
      repository.barrier!.complete();
      await Future.wait([
        initialization,
        creation
      ]);
      expect(controller.player!.monthlyIncome, inInclusiveRange(1980, 2420));
      expect(controller.engine.incomeData!.surveyYear, 2024);
      expect(controller.guestMode, isTrue);
      expect(repository.incomeLoads, 1);
    });

    test('saved salaries are preserved after reload and month-end', () async {
      repository.user = User(id: 'user', appMetadata: const {}, userMetadata: const {}, aud: 'authenticated', createdAt: '');
      repository.saved = controller.engine.createPlayer('Saved household', 25, HouseholdTier.B40).copyWith(monthlyIncome: 7777);
      await controller.initialize();
      expect(controller.player!.monthlyIncome, 7777);
      expect(controller.engine.incomeData!.surveyYear, 2024);
      final next = controller.engine.endMonth(controller.player!).player;
      expect(next.monthlyIncome, 7777);
    });

    test('failed requests allow guest creation with fallback income', () async {
      repository.fail = true;
      await controller.initialize();
      controller.playAsGuest();
      await controller.createPlayer('Guest', 25, HouseholdTier.B40);
      expect(controller.loading, isFalse);
      expect(controller.engine.incomeData, isNull);
      expect(controller.player!.monthlyIncome, inInclusiveRange(1980, 2420));
    });

    test('empty or incomplete tables use fallback income', () async {
      repository.rows = incomeRows()..removeLast();
      await controller.initialize();
      expect(controller.engine.incomeData, isNull);
      expect(controller.loading, isFalse);
    });

    test('a disposed controller can finish its pending request safely', () async {
      repository.barrier = Completer<void>();
      final initialization = controller.initialize();
      controller.dispose();
      repository.barrier!.complete();
      await initialization;
      controller = GameController(IncomeRepository());
    });
  });
}
