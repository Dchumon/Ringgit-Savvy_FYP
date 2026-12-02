import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/widgets/tutorial_pointer.dart';

void main() {
  testWidgets('the tutorial highlight follows full-width and compact buttons',
      (tester) async {
    for (final fullWidth in [true, false]) {
      const pointerKey = ValueKey('pointer');
      const buttonKey = ValueKey('button');
      Widget button(bool active) => TutorialPointer(
            key: pointerKey,
            active: active,
            child: FilledButton(
              key: buttonKey,
              onPressed: () {},
              child: const Text('Review basket'),
            ),
          );
      Future<void> show(bool active) async {
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: Center(
              child: fullWidth
                  ? SizedBox(width: 400, child: button(active))
                  : button(active),
            ),
          ),
        ));
        await tester.pumpAndSettle();
      }

      await show(false);
      final original = tester.getRect(find.byKey(buttonKey));
      await show(true);
      expect(tester.getRect(find.byKey(buttonKey)), original);
      expect(tester.getRect(find.byKey(pointerKey)), original);
    }
  });
}
