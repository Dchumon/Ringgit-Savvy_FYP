import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/auth_screen.dart';
import 'package:rumah_ku_game/src/screens/reset_password_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RecoveryRepository extends GameRepository {
  RecoveryRepository() : super(supabaseEnabled: true);

  final events = StreamController<AuthState>.broadcast();
  User? user;
  String? resetEmail;
  String? newPassword;
  AuthException? resetError;
  bool recoveryRequested = false;
  int accountLoads = 0;
  bool redirectCleared = false;

  @override
  Stream<AuthState> get authChanges => events.stream;

  @override
  User? get currentUser => user;

  @override
  bool get passwordRecoveryRequested => recoveryRequested;

  @override
  Future<void> requestPasswordReset(String email) async {
    if (resetError != null) throw resetError!;
    resetEmail = email;
  }

  @override
  Future<void> updatePassword(String password) async {
    newPassword = password;
  }

  @override
  Future<PlayerState?> initialize() async {
    accountLoads++;
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> loadCpiRows() async => [];

  @override
  Future<List<Map<String, dynamic>>> loadIncomePercentiles() async => [];

  @override
  Future<List<SpendingMonth>> loadHistory() async => [];

  @override
  Future<void> signOut() async {
    user = null;
    events.add(AuthState(AuthChangeEvent.signedOut, null));
  }

  @override
  Future<void> clearPasswordRecoveryRedirect() async {
    redirectCleared = true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late RecoveryRepository repository;
  late GameController controller;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('xyz.luan/audioplayers.global'),
      (_) async => null,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('xyz.luan/audioplayers.global/events'),
      (_) async => null,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('xyz.luan/audioplayers'),
      (call) async {
        if (call.method == 'create') {
          final playerId = (call.arguments as Map)['playerId'];
          messenger.setMockMethodCallHandler(
            MethodChannel('xyz.luan/audioplayers/events/$playerId'),
            (_) async => null,
          );
        }
        return null;
      },
    );
    repository = RecoveryRepository();
    controller = GameController(repository);
  });

  tearDown(() async {
    controller.dispose();
    await repository.events.close();
  });

  testWidgets('reset request validates email without requiring a password',
      (tester) async {
    await tester
        .pumpWidget(MaterialApp(home: AuthScreen(controller: controller)));
    await tester.enterText(
        find.byType(TextFormField).first, ' person@example.com ');
    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pump();

    expect(repository.resetEmail, 'person@example.com');
    expect(find.text('Use at least 6 characters'), findsNothing);
    expect(find.textContaining('If an account exists for this email'),
        findsOneWidget);
  });

  testWidgets('invalid email does not request a reset', (tester) async {
    await tester
        .pumpWidget(MaterialApp(home: AuthScreen(controller: controller)));
    await tester.enterText(find.byType(TextFormField).first, 'invalid');
    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pump();

    expect(repository.resetEmail, isNull);
    expect(find.text('Enter a valid email'), findsOneWidget);
  });

  testWidgets('Supabase email errors are displayed', (tester) async {
    repository.resetError = const AuthException('Email rate limit exceeded');
    await tester
        .pumpWidget(MaterialApp(home: AuthScreen(controller: controller)));
    await tester.enterText(
        find.byType(TextFormField).first, 'person@example.com');
    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pump();

    expect(find.text('Email rate limit exceeded'), findsOneWidget);
  });

  test('recovery takes priority over sign-in while a guest is playing',
      () async {
    controller.playAsGuest();
    repository.events.add(AuthState(AuthChangeEvent.passwordRecovery, null));
    repository.events.add(AuthState(AuthChangeEvent.signedIn, null));
    await Future<void>.delayed(Duration.zero);

    expect(controller.passwordRecovery, isTrue);
    expect(repository.accountLoads, 0);
    await expectLater(controller.updatePassword('new-password'),
        throwsA(isA<AuthException>()));
  });

  testWidgets('passwords must match before updating the recovered account',
      (tester) async {
    repository.user = User(
      id: 'recovered-user',
      appMetadata: const {},
      userMetadata: const {},
      aud: 'authenticated',
      createdAt: '',
      email: 'person@example.com',
    );
    controller.passwordRecovery = true;
    await tester.pumpWidget(
        MaterialApp(home: ResetPasswordScreen(controller: controller)));
    await tester.enterText(find.byType(TextFormField).first, 'new-password');
    await tester.enterText(
        find.byType(TextFormField).last, 'different-password');
    await tester.tap(find.text('Update password'));
    await tester.pump();
    expect(repository.newPassword, isNull);
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).last, 'new-password');
    await tester.tap(find.text('Update password'));
    await tester.pump();
    expect(repository.newPassword, 'new-password');
    expect(find.text('Password updated'), findsOneWidget);

    await tester.tap(find.text('Continue to RinggitSavvy'));
    await tester.pump();
    expect(controller.passwordRecovery, isFalse);
    expect(repository.redirectCleared, isTrue);
    expect(repository.accountLoads, 1);
  });

  testWidgets('expired recovery link disables password changes',
      (tester) async {
    repository.user = User(
      id: 'existing-user',
      appMetadata: const {},
      userMetadata: const {},
      aud: 'authenticated',
      createdAt: '',
      email: 'person@example.com',
    );
    controller.passwordRecovery = true;
    repository.events.addError(const AuthException('Expired recovery code'));
    await tester.pumpWidget(
        MaterialApp(home: ResetPasswordScreen(controller: controller)));
    await tester.pump();

    final button = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Update password'));
    expect(button.onPressed, isNull);
    expect(find.textContaining('This reset link is invalid or has expired'),
        findsOneWidget);

    await tester.tap(find.text('Back to log in'));
    await tester.pump();
    expect(controller.passwordRecovery, isFalse);
    expect(controller.sessionSelected, isFalse);
    expect(repository.redirectCleared, isTrue);
  });

  test('reset redirect takes priority over a restored account on startup',
      () async {
    controller.dispose();
    repository.recoveryRequested = true;
    repository.user = User(
      id: 'recovered-user',
      appMetadata: const {},
      userMetadata: const {},
      aud: 'authenticated',
      createdAt: '',
    );
    controller = GameController(repository);
    await controller.initialize();

    expect(controller.passwordRecovery, isTrue);
    expect(controller.loading, isFalse);
    expect(repository.accountLoads, 0);
  });

  test('expired session after password update returns to login', () async {
    controller.passwordRecovery = true;
    controller.sessionSelected = true;
    await controller.finishPasswordRecovery();

    expect(controller.passwordRecovery, isFalse);
    expect(controller.sessionSelected, isFalse);
    expect(controller.loading, isFalse);
    expect(repository.redirectCleared, isTrue);
  });
}
