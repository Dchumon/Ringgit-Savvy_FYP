import 'package:flutter/material.dart';
import '../app.dart';
import '../glossary.dart';
import '../localization.dart';
import '../models.dart';
import '../screens/glossary_screen.dart';
import 'common.dart';
import 'tutorial_pointer.dart';

class InsuranceTile extends StatelessWidget {
  const InsuranceTile({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final p = controller.player!;
    final s = appStrings(context);
    final colors = Theme.of(context).colorScheme;
    return TutorialPointer(
      active: TutorialTargets.pointsTo(context, TutorialTarget.insurance),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: ListTile(
          key: const ValueKey('manage-cover'),
          leading: CircleAvatar(
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              child: Icon(p.premiums > 0
                  ? Icons.verified_user_outlined
                  : Icons.shield_outlined)),
          title: Text(s.coverTitle,
              style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle:
              Text(p.premiums == 0 ? s.coverOff : s.mo(ringgit(p.premiums))),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () async {
            final selected = await showModalBottomSheet<Set<Cover>>(
                useSafeArea: true,
                showDragHandle: true,
                isScrollControlled: true,
                constraints: const BoxConstraints(maxWidth: 560),
                context: context,
                builder: (_) =>
                    _CoverOptions(controller: controller, player: p));
            if (!context.mounted) return;
            if (selected != null && identical(p, controller.player)) {
              controller.updateCover(selected);
            }
            TutorialTargets.report(context, TutorialTarget.insurance);
          },
        ),
      ),
    );
  }
}

class _CoverOptions extends StatefulWidget {
  const _CoverOptions({required this.controller, required this.player});
  final GameController controller;
  final PlayerState player;

  @override
  State<_CoverOptions> createState() => _CoverOptionsState();
}

class _CoverOptionsState extends State<_CoverOptions> {
  late final selected = widget.player.activeCover;

  @override
  Widget build(BuildContext context) {
    final p = widget.player;
    final s = appStrings(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final preview = p.withCover(selected);
    final net = widget.controller.engine.projectedShoppingNet(preview);
    final noCover =
        widget.controller.engine.projectedShoppingNet(p.withCover({}));
    Widget row(String title, double amount, {bool accent = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [
          Expanded(child: Text(title)),
          const SizedBox(width: 8),
          Flexible(
              child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(ringgit(amount),
                      textAlign: TextAlign.end,
                      style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: amount < 0
                              ? colors.error
                              : accent
                                  ? colors.primary
                                  : null)))),
        ]));
    Widget explanation(Cover policy) {
      final health = policy == Cover.medical;
      final bill = health ? 200.0 : 600.0;
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Divider(height: 24),
        Text(health ? s.coverMedical : s.coverVehicle,
            style: theme.textTheme.titleMedium),
        Text(health ? s.coverHealthOnly : s.coverVehicleOnly),
        const SizedBox(height: 6),
        Text(
            s.coverExample(ringgit(bill), ringgit(bill - policy.benefit(bill))),
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.primary)),
      ]);
    }

    void details() {
      showDialog<void>(
          context: context,
          builder: (dialog) => AlertDialog(
                scrollable: true,
                title: Text(s.coverDetails),
                content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.coverStart),
                      for (final policy in Cover.values) explanation(policy),
                      const Divider(height: 24),
                      Text(s.coverForecast, style: theme.textTheme.labelLarge),
                      row(s.coverNoPlan, noCover),
                      row(s.coverCompare, net, accent: true),
                      const Divider(height: 24),
                      Text(s.coverGame, style: theme.textTheme.bodySmall),
                    ]),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(dialog),
                      child: Text(
                          MaterialLocalizations.of(dialog).closeButtonLabel))
                ],
              ));
    }

    Widget option(Cover policy) {
      final health = policy == Cover.medical;
      final enabled = policy.available(p);
      final active = selected.contains(policy);
      final tint = health ? Colors.teal : Colors.blue;
      final color =
          theme.brightness == Brightness.dark ? tint.shade200 : tint.shade800;
      return Container(
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
              border: Border.all(
                  color: active ? colors.primary : colors.outlineVariant),
              color: active
                  ? colors.primaryContainer.withValues(alpha: .32)
                  : colors.surface,
              borderRadius: BorderRadius.circular(18)),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Material(
                type: MaterialType.transparency,
                child: SwitchListTile(
                    key: ValueKey('cover-${policy.name}'),
                    secondary: CircleAvatar(
                        radius: 18,
                        backgroundColor: color.withValues(alpha: .12),
                        child: Icon(
                            health
                                ? Icons.medical_services_outlined
                                : Icons.directions_car_rounded,
                            color: color,
                            size: 21)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                    title: Text(health ? s.coverMedical : s.coverVehicle,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                    subtitle: Text(enabled
                        ? s.mo(ringgit(policy.monthly))
                        : s.coverNeedCar),
                    value: active,
                    onChanged: enabled
                        ? (v) => setState(() {
                              if (v) {
                                selected.add(policy);
                              } else {
                                selected.remove(policy);
                              }
                            })
                        : null)),
            if (enabled)
              Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(health ? s.coverClinicEvent : s.coverCarEvent,
                            style: theme.textTheme.bodySmall),
                        Text(
                            s.coverRate(policy.percent.toString(),
                                ringgit(policy.limit)),
                            style: theme.textTheme.labelLarge?.copyWith(
                                color: color, fontWeight: FontWeight.w800)),
                      ])),
          ]));
    }

    return SafeArea(
        top: false,
        child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    Expanded(
                        child: Text(s.coverTitle,
                            style: theme.textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w900))),
                    const GlossaryInfoButton(GlossaryTerm.insurance),
                    const CloseButton(),
                  ]),
                  Flexible(
                      child: SingleChildScrollView(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                        Text(s.coverRenewal, style: theme.textTheme.bodyMedium),
                        for (final policy in Cover.values) option(policy),
                        TextButton.icon(
                            onPressed: details,
                            icon: const Icon(Icons.help_outline_rounded,
                                size: 18),
                            label: Text(s.coverDetails)),
                      ]))),
                  const Divider(),
                  row(s.coverMonthlyCost, preview.premiums),
                  row(s.coverForecast, net, accent: true),
                  const SizedBox(height: 8),
                  FilledButton(
                      key: const ValueKey('save-cover'),
                      onPressed: () => Navigator.pop(context, selected),
                      child: Text(s.coverConfirm)),
                ])));
  }
}
