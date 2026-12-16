import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/shop_street.dart';
import 'purchases_screen.dart';

Future<void> openAirport(BuildContext context, GameController controller) =>
    Navigator.of(context).push<void>(MaterialPageRoute(
        builder: (_) => AirportScreen(controller: controller)));

class AirportScreen extends StatefulWidget {
  const AirportScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<AirportScreen> createState() => _AirportScreenState();
}

class _AirportScreenState extends State<AirportScreen> {
  FlightRoute route = FlightRoute.langkawi;
  Cabin cabin = Cabin.economy;
  int travellers = 1;
  bool reviewing = false;
  GameController get game => widget.controller;

  Future<void> _review(ReturnFlight trip) async {
    if (reviewing) return;
    reviewing = true;
    game.reviewFlight(trip.route);
    final p = game.player!;
    final s = appStrings(context);
    final total = trip.price(p, travellers);
    final difference = money(p.bankBalance - total);
    final blocked = p.isMinor
        ? s.airAge
        : p.bookedTrip != null
            ? s.airLimit
            : difference < 0
                ? s.airNoCash
                : null;
    final confirm = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
                scrollable: true,
                title: Text(s.airReview),
                content: SizedBox(
                    width: 380,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _TripSummary(
                              game: game,
                              player: p,
                              trip: trip,
                              count: travellers,
                              review: true),
                          const Divider(height: 24),
                          if (blocked == null) ...[
                            _Amount(s.airDebit, difference, emphasis: true),
                            const SizedBox(height: 8),
                            Text(s.airRefund,
                                style: Theme.of(context).textTheme.bodySmall)
                          ] else
                            Text(blocked,
                                style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.error)),
                        ])),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(dialog, false),
                      child: Text(s.airBack)),
                  if (blocked == null)
                    FilledButton(
                        key: const ValueKey('confirm-flight'),
                        onPressed: () => Navigator.pop(dialog, true),
                        child: Text(s.airBook)),
                ]));
    reviewing = false;
    if (!mounted || confirm != true) return;
    if (!identical(game.player, p)) {
      showMessage(context, s.airChanged);
      return;
    }
    final error = game.buy(trip.ticket, PaymentPlan.once, quantity: travellers);
    if (error != null) {
      showMessage(context, error);
      return;
    }
    showMessage(context, s.airSuccess);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    return ListenableBuilder(
        listenable: game,
        builder: (context, _) {
          final p = game.player;
          if (p == null) return const Scaffold();
          final trip = ReturnFlight(route, cabin);
          final booking = p.bookedTrip;
          final quest =
              p.quests.where((q) => q.id == 'compare_flights').firstOrNull;
          final title =
              t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900);
          final aside =
              t.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant);
          final choices =
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(s.airWhere, style: title),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 6, children: [
              for (final destination in FlightRoute.values)
                ChoiceChip(
                    key: ValueKey('route-${destination.code}'),
                    label: Text(destination.destination),
                    selected: route == destination,
                    selectedColor: c.primary,
                    checkmarkColor: c.onPrimary,
                    labelStyle: t.textTheme.labelLarge?.copyWith(
                        color: route == destination ? c.onPrimary : c.onSurface,
                        fontWeight: FontWeight.w700),
                    onSelected: (_) => setState(() => route = destination))
            ]),
            if (p.householdSize > 1) ...[
              const SizedBox(height: 10),
              Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(s.airPeople, style: t.textTheme.titleMedium),
                    QuantityStepper(
                        quantity: travellers,
                        onDecrease: travellers <= 1
                            ? null
                            : () => setState(() => travellers--),
                        onIncrease: travellers >= p.householdSize
                            ? null
                            : () => setState(() => travellers++)),
                  ])
            ],
            const SizedBox(height: 18),
            Wrap(
                spacing: 12,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(s.airSeat, style: title),
                  Text(s.airUnit, style: aside)
                ]),
            for (final option in Cabin.values)
              Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _CabinOption(
                      cabin: option,
                      chosen: cabin == option,
                      price: ReturnFlight(route, option).price(p, 1),
                      onTap: () => setState(() => cabin = option))),
          ]);
          final ticket = Card.outlined(
              margin: EdgeInsets.zero,
              child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(children: [
                          Icon(Icons.flight_takeoff_rounded, color: c.primary),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(s.airTrip,
                                  style: title?.copyWith(color: c.primary))),
                        ]),
                        const SizedBox(height: 18),
                        _TripSummary(
                            game: game,
                            player: p,
                            trip: trip,
                            count: travellers),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                            key: const ValueKey('review-flight'),
                            onPressed: () => _review(trip),
                            style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 50)),
                            iconAlignment: IconAlignment.end,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: Text(s.airReview)),
                        const SizedBox(height: 8),
                        Text(p.isMinor ? s.airAge : s.airReviewOnly,
                            style: aside, textAlign: TextAlign.center)
                      ])));
          return Scaffold(
              appBar: AppBar(
                  title: Text(s.airTitle,
                      style: t.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800))),
              body: SafeArea(
                  child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 30),
                      child: Center(
                          child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1080),
                              child: LayoutBuilder(builder: (context, box) {
                                final wide = box.maxWidth >= 810 &&
                                    MediaQuery.textScalerOf(context).scale(14) <
                                        19;
                                return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      const _AirportBanner(),
                                      const SizedBox(height: 14),
                                      Wrap(
                                          alignment: WrapAlignment.spaceBetween,
                                          runSpacing: 8,
                                          spacing: 14,
                                          children: [
                                            Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                      Icons
                                                          .account_balance_wallet_outlined,
                                                      color: c.primary,
                                                      size: 20),
                                                  const SizedBox(width: 8),
                                                  Flexible(
                                                      child: Text(
                                                          '${s.airWallet}  ·  ${ringgit(p.bankBalance)}',
                                                          style: t.textTheme
                                                              .titleSmall)),
                                                ]),
                                            if (quest != null)
                                              Text(
                                                  '${s.airCompareTitle}  ·  ${quest.progress} / ${quest.target}',
                                                  style: t.textTheme.titleSmall
                                                      ?.copyWith(
                                                          color: c.primary)),
                                          ]),
                                      if (booking != null) ...[
                                        const SizedBox(height: 12),
                                        Card(
                                            color: c.secondaryContainer,
                                            margin: EdgeInsets.zero,
                                            child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 14,
                                                        vertical: 10),
                                                child: Wrap(
                                                    alignment: WrapAlignment
                                                        .spaceBetween,
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                          '${s.airSuccess} · ${purchaseTitle(context, booking)}',
                                                          style: TextStyle(
                                                              color: c
                                                                  .onSecondaryContainer)),
                                                      TextButton.icon(
                                                          onPressed: () => Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder: (_) =>
                                                                      PurchasesScreen(
                                                                          controller:
                                                                              game))),
                                                          icon: const Icon(Icons
                                                              .confirmation_number_outlined),
                                                          label: Text(
                                                              s.airManage)),
                                                    ])))
                                      ],
                                      const SizedBox(height: 18),
                                      if (wide)
                                        Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(flex: 6, child: choices),
                                              const SizedBox(width: 24),
                                              Expanded(flex: 5, child: ticket)
                                            ])
                                      else ...[
                                        choices,
                                        const SizedBox(height: 18),
                                        ticket
                                      ]
                                    ]);
                              }))))));
        });
  }
}

class _AirportBanner extends StatelessWidget {
  const _AirportBanner();
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final s = appStrings(context);
    return LayoutBuilder(builder: (context, box) {
      final narrow =
          box.maxWidth < 620 || MediaQuery.textScalerOf(context).scale(14) > 18;
      final header = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.airHero,
                style: (narrow
                        ? t.textTheme.headlineSmall
                        : t.textTheme.headlineLarge)
                    ?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: narrow ? null : const Color(0xff073c39))),
            const SizedBox(height: 4),
            Text(s.airFrom,
                style: t.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: narrow ? null : const Color(0xff17374b)))
          ]);
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(alignment: Alignment.centerLeft, children: [
              AspectRatio(
                  aspectRatio: narrow ? 2.7 : 4.25,
                  child: Image.asset(StreetShop.airport.image,
                      fit: BoxFit.cover,
                      alignment: const Alignment(.2, -.20),
                      excludeFromSemantics: true)),
              if (!narrow) ...[
                const Positioned.fill(
                    child: DecoratedBox(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                  Color(0xe6f1fcff),
                  Color(0xa6f1fcff),
                  Color(0x00f1fcff)
                ], stops: [
                  0,
                  .27,
                  .45
                ])))),
                Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: SizedBox(width: box.maxWidth * .36, child: header))
              ],
            ])),
        if (narrow) ...[const SizedBox(height: 12), header]
      ]);
    });
  }
}

class _CabinOption extends StatelessWidget {
  const _CabinOption(
      {required this.cabin,
      required this.chosen,
      required this.price,
      required this.onTap});
  final Cabin cabin;
  final bool chosen;
  final double price;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final (icon, accent, detail) = switch (cabin) {
      Cabin.economy => (
          Icons.airline_seat_recline_normal_rounded,
          const Color(0xff275788),
          s.airBag
        ),
      Cabin.business => (
          Icons.airline_seat_recline_extra_rounded,
          const Color(0xff944306),
          s.airLeg
        ),
      Cabin.first => (
          Icons.airline_seat_flat_rounded,
          const Color(0xff6c408a),
          s.airSuite
        ),
    };
    final priceText = Text(ringgit(price),
        style: t.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: chosen ? c.primary : c.onSurface));
    return Semantics(
        selected: chosen,
        button: true,
        child: Material(
            key: ValueKey('cabin-${cabin.name}'),
            clipBehavior: Clip.antiAlias,
            color: chosen
                ? Color.alphaBlend(c.primary.withValues(alpha: .09), c.surface)
                : c.surface,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                    color: chosen ? c.primary : c.outlineVariant,
                    width: chosen ? 2 : 1)),
            child: InkWell(
                onTap: onTap,
                child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: LayoutBuilder(builder: (context, box) {
                      final compact = box.maxWidth < 410 ||
                          MediaQuery.textScalerOf(context).scale(14) > 16;
                      return Row(children: [
                        Container(
                            width: compact ? 44 : 60,
                            height: compact ? 48 : 60,
                            decoration: BoxDecoration(
                                color: Color.alphaBlend(
                                    accent.withValues(alpha: .16),
                                    Colors.white),
                                borderRadius: BorderRadius.circular(14)),
                            child: Icon(icon,
                                color: accent, size: compact ? 30 : 38)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(cabinName(s, cabin),
                                  style: t.textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w800)),
                              Text(detail,
                                  style: t.textTheme.bodySmall
                                      ?.copyWith(color: c.onSurfaceVariant)),
                              if (compact) priceText
                            ])),
                        if (!compact) priceText,
                        const SizedBox(width: 10),
                        Icon(
                            chosen
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: chosen ? c.primary : c.outline),
                      ]);
                    })))));
  }
}

class _TripSummary extends StatelessWidget {
  const _TripSummary(
      {required this.game,
      required this.player,
      required this.trip,
      required this.count,
      this.review = false});
  final GameController game;
  final PlayerState player;
  final ReturnFlight trip;
  final int count;
  final bool review;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final s = appStrings(context);
    final total = trip.price(player, count);
    final room = game.engine.afterEssentialTargets(player);
    final left = money(room - total);
    final effect = trip.additionalEffect(player);
    final hint = t.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant);
    Widget city(String code, String name, bool end) => Column(
            crossAxisAlignment:
                end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Text(code,
                  style: t.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w900)),
              Text(name,
                  style: hint, textAlign: end ? TextAlign.end : TextAlign.start)
            ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: city('KUL', 'Kuala Lumpur', false)),
        Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Icon(Icons.connecting_airports_rounded,
                color: c.primary, size: 28)),
        Expanded(child: city(trip.route.code, trip.route.destination, true)),
      ]),
      const SizedBox(height: 10),
      Text(
          [
            s.airReturn,
            count == 1 ? s.airOne : s.airCount(count),
            cabinName(s, trip.cabin)
          ].join(' · '),
          style: t.textTheme.labelLarge,
          textAlign: TextAlign.center),
      const SizedBox(height: 16),
      Row(children:[
        for(int i=0;i<24;i++)
          Expanded(child:FractionallySizedBox(widthFactor:.55,child:Container(height:2,color:c.outlineVariant)))
      ]),
      const SizedBox(height: 12),
      _Amount(s.airAvailable, room),
      _Amount(s.airCost, -total),
      const Divider(height: 18),
      _Amount(left < 0 ? s.airShort : s.airRemaining, left, emphasis: true),
      Text(s.airBudget, style: hint),
      if (left < 0)
        Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(s.airWarning,
                style: hint?.copyWith(
                    color: c.error, fontWeight: FontWeight.w600))),
      if (player.bookedTrip == null && !player.isMinor) ...[
        const SizedBox(height: 12),
        Wrap(
            spacing: 12,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(s.airTiming, style: hint),
              Text('${s.wellbeingJoy} +${effect.joy}',
                  style: t.textTheme.labelLarge?.copyWith(color: c.primary)),
              Text('${s.wellbeingStress} ${effect.stress}',
                  style: t.textTheme.labelLarge?.copyWith(color: c.primary)),
            ]),
        if (!review && money(player.bankBalance - total) < 0)
          Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(s.airNoCash, style: TextStyle(color: c.error)))
      ],
    ]);
  }
}

class _Amount extends StatelessWidget {
  const _Amount(this.label, this.amount, {this.emphasis = false});
  final String label;
  final double amount;
  final bool emphasis;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(label,
                  style: emphasis
                      ? t.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w800)
                      : t.textTheme.bodyMedium),
              Text(ringgit(amount),
                  style: (emphasis
                          ? t.textTheme.titleLarge
                          : t.textTheme.titleSmall)
                      ?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: emphasis
                              ? (amount < 0
                                  ? t.colorScheme.error
                                  : t.colorScheme.primary)
                              : null))
            ]));
  }
}
