import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../app.dart';
import '../models.dart';
import '../glossary.dart';
import '../screens/glossary_screen.dart';
import '../localization.dart';
import 'common.dart';
import 'tutorial_pointer.dart';

part 'dining_receipt.dart';

Future<void> showUtilityBill(BuildContext context, GameController controller) {
  final guide = TutorialTargets.pointsTo(context, TutorialTarget.bill);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 480),
    builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => Column(children: [
                Row(children: [
                  Expanded(
                      child: Text(appStrings(context).dashBills,
                          style: Theme.of(context).textTheme.titleLarge)),
                  const CloseButton()
                ]),
                UtilityReceipt(controller: controller, guide: guide),
                if (guide && controller.utilityBillOutstanding <= 0)
                  FilledButton(
                      onPressed: () => Navigator.pop(sheet),
                      child: Text(appStrings(context).continueButton))
              ])),
    )),
  );
}

class UtilityReceipt extends StatelessWidget {
  const UtilityReceipt(
      {super.key, required this.controller, this.guide = false});
  final GameController controller;
  final bool guide;
  static const ink = Color(0xff29332e);

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final player = controller.player!;
    final due = controller.utilityBillOutstanding;
    final paid = due <= 0;
    final hasHome = player.currentHome != null;
    final number = player.month.toString().padLeft(4, '0');
    final status = !hasHome
        ? s.dashBillZero
        : translate(context, paid ? 'PAID' : 'PAYMENT REQUIRED');
    Widget line(String label, double amount, {bool strong = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Expanded(
              child: Text(translate(context, label),
                  style: TextStyle(
                      fontWeight: strong ? FontWeight.w900 : FontWeight.w500))),
          const SizedBox(width: 10),
          Expanded(
              child: Align(
                  alignment: Alignment.centerRight,
                  child: _DotPrint(ringgit(amount), height: strong ? 17 : 14))),
        ]));
    final receipt = PhysicalShape(
        clipper: const _PaperEdge(),
        color: const Color(0xfffffcf1),
        elevation: 4,
        shadowColor: Colors.black45,
        child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
            child: DefaultTextStyle(
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontSize: 13, height: 1.4, color: ink),
                child: Column(children: [
                  const _DotPrint('RINGGIT SAVVY', height: 22),
                  const SizedBox(height: 8),
                  Text(s.utilityReceiptMonth('${player.month}'),
                      textAlign: TextAlign.center),
                  Text(s.uTIL(number, status),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const _Rule(),
                  Text(
                      !hasHome
                          ? translate(context,
                              'No home owned or rented. No utility fees apply.')
                          : s.monthlyUtilitiesForFeesUpdateWhenYou(
                              translate(context, player.currentHome!.name)),
                      textAlign: TextAlign.center),
                  Text(pricingText(context, player.cpiMonth),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11)),
                  const SizedBox(height: 10),
                  for (final entry in player.utilityLines.entries)
                    line(entry.key, entry.value),
                  const _Rule(),
                  line('Total', controller.utilityBillTotal),
                  line('Payments credited', controller.utilityBillPaid),
                  line('Outstanding', due, strong: true),
                  const _Rule(),
                  if (hasHome)
                    Text(
                        translate(
                            context,
                            paid
                                ? 'Utilities settled for this month.'
                                : 'Settle this receipt before ending the month. Utility purchases count towards this bill.'),
                        textAlign: TextAlign.center),
                  const SizedBox(height: 14),
                  if (paid && hasHome)
                    Transform.rotate(
                        angle: -.095,
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 3),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color(0xff147455), width: 2.6),
                                borderRadius: BorderRadius.circular(4)),
                            child: Text(status,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 20,
                                    color: Color(0xff147455),
                                    letterSpacing: 3))))
                  else if (hasHome)
                    ExcludeSemantics(
                        child: SizedBox(
                            height: 30,
                            width: 166,
                            child: CustomPaint(painter: _Barcode(number)))),
                ]))));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TweenAnimationBuilder<double>(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 340),
          tween: Tween(begin: 0, end: 1),
          curve: Curves.easeOut,
          builder: (_, value, child) => ClipRect(
              child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: value,
                  child: child)),
          child: receipt),
      if (!paid && player.bankBalance < due)
        Padding(
            padding: const EdgeInsets.only(top: 10),
            child: AppText(
                'Insufficient funds: paying will make your bank balance negative.',
                style: TextStyle(color: Theme.of(context).colorScheme.error))),
      const SizedBox(height: 14),
      if (hasHome && !(paid && guide))
        TutorialPointer(
            active: guide && !paid,
            child: FilledButton.icon(
              onPressed: paid
                  ? null
                  : () {
                      controller.payUtilityReceipt();
                      if (!guide) showMessage(context, 'Utility receipt paid.');
                    },
              icon: Icon(paid ? Icons.check_circle : Icons.payments_outlined),
              label:
                  Text(paid ? translate(context, 'Paid') : s.pay(ringgit(due))),
            )),
    ]);
  }
}

class _PaperEdge extends CustomClipper<Path> {
  const _PaperEdge();
  @override
  Path getClip(Size size) {
    final count = math.max(1, (size.width / 12).round());
    final step = size.width / count;
    final path = Path();
    for (var i = 0; i < count; i++) {
      path
        ..lineTo((i + .5) * step, 6)
        ..lineTo((i + 1) * step, 0);
    }
    path.lineTo(size.width, size.height);
    for (var i = count; i > 0; i--) {
      path
        ..lineTo((i - .5) * step, size.height - 6)
        ..lineTo((i - 1) * step, size.height);
    }
    return path..close();
  }

  @override
  bool shouldReclip(_PaperEdge oldClipper) => false;
}

class _Rule extends StatelessWidget {
  const _Rule();
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: LayoutBuilder(
          builder: (_, c) =>
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                for (int i = 0; i < c.maxWidth ~/ 9; i++)
                  const SizedBox(
                      width: 5,
                      height: 1,
                      child: ColoredBox(color: UtilityReceipt.ink))
              ])));
}

// Original 5 x 7 printer glyphs. Each row is a five-bit mask. Only the
// masthead and RM amounts use them, so translated labels use the app font.
class _DotPrint extends StatelessWidget {
  const _DotPrint(this.text, {required this.height});
  final String text;
  final double height;
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.textScalerOf(context).scale(height);
    return Semantics(
        label: text,
        child: FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomPaint(
                size: Size((text.length * 6 - 1) * h / 7, h),
                painter: _Glyphs(text))));
  }
}

class _Glyphs extends CustomPainter {
  const _Glyphs(this.text);
  final String text;
  static const rows = {
    'R': [30, 17, 17, 30, 20, 18, 17],
    'M': [17, 27, 21, 21, 17, 17, 17],
    'I': [31, 4, 4, 4, 4, 4, 31],
    'N': [17, 25, 25, 21, 19, 19, 17],
    'G': [14, 17, 16, 23, 17, 17, 14],
    'T': [31, 4, 4, 4, 4, 4, 4],
    'S': [15, 16, 16, 14, 1, 1, 30],
    'A': [14, 17, 17, 31, 17, 17, 17],
    'V': [17, 17, 17, 17, 17, 10, 4],
    'Y': [17, 17, 10, 4, 4, 4, 4],
    '0': [14, 17, 19, 21, 25, 17, 14],
    '1': [4, 12, 4, 4, 4, 4, 14],
    '2': [14, 17, 1, 2, 4, 8, 31],
    '3': [30, 1, 1, 14, 1, 1, 30],
    '4': [2, 6, 10, 18, 31, 2, 2],
    '5': [31, 16, 16, 30, 1, 1, 30],
    '6': [14, 16, 16, 30, 17, 17, 14],
    '7': [31, 1, 2, 4, 8, 8, 8],
    '8': [14, 17, 17, 14, 17, 17, 14],
    '9': [14, 17, 17, 15, 1, 1, 14],
    '.': [0, 0, 0, 0, 0, 6, 6],
    ',': [0, 0, 0, 0, 6, 4, 8],
    '-': [0, 0, 0, 31, 0, 0, 0],
  };
  @override
  void paint(Canvas canvas, Size size) {
    final brush = Paint()..color = UtilityReceipt.ink;
    final pitch = size.height / 7;
    for (int i = 0; i < text.length; i++) {
      final glyph = rows[text[i]];
      if (glyph == null) continue;
      for (int y = 0; y < 7; y++) {
        for (int x = 0; x < 5; x++) {
          if (glyph[y] & (16 >> x) != 0) {
            canvas.drawCircle(
                Offset((i * 6 + x + .5) * pitch, (y + .5) * pitch),
                pitch * .44,
                brush);
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Glyphs oldDelegate) => oldDelegate.text != text;
}

class _Barcode extends CustomPainter {
  const _Barcode(this.number);
  final String number;
  @override
  void paint(Canvas canvas, Size size) {
    final brush = Paint()..color = UtilityReceipt.ink;
    final widths = math.Random(int.parse(number));
    for (double x = 0; x < size.width - 4;) {
      final width = 1.0 + widths.nextInt(4);
      canvas.drawRect(Rect.fromLTWH(x, 0, width, size.height), brush);
      x += width + 1 + widths.nextInt(3);
    }
  }

  @override
  bool shouldRepaint(_Barcode oldDelegate) => oldDelegate.number != number;
}
