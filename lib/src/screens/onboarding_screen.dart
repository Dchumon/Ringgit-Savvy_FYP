import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final nameController = TextEditingController();
  int age = 25;
  HouseholdTier tier = HouseholdTier.b40;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: widget.controller.leaveSession,
                            child: Text(widget.controller.guestMode ? 'Back to sign in' : 'Log out'),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(99)),
                          child: const Text('MALAYSIAN MONEY SIM', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.3)),
                        ),
                        const SizedBox(height: 15),
                        Text('Bina rumah.\nBina daya tahan.', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, height: .98)),
                        const SizedBox(height: 12),
                        Text('Manage a household month by month. Your choices shape your bank balance, home and future.', style: Theme.of(context).textTheme.bodyLarge),
                        const SizedBox(height: 28),
                        TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Household name', prefixIcon: Icon(Icons.groups_rounded))),
                        const SizedBox(height: 15),
                        Row(children: [
                          Text('Age', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                          const Spacer(),
                          Text('$age', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                        ]),
                        Slider(value: age.toDouble(), min: 10, max: 80, divisions: 70, label: '$age', onChanged: (value) => setState(() => age = value.round())),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: .55), borderRadius: BorderRadius.circular(14)),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            const Icon(Icons.info_outline_rounded, size: 20),
                            const SizedBox(width: 10),
                            Expanded(child: Text(age < 18 ? 'Under 18: you receive a parental allowance and age-appropriate expenses and quests.' : '18+: you independently manage household income, bills, assets and debt.')),
                          ]),
                        ),
                        const SizedBox(height: 22),
                        Text('Choose a household class', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 10),
                        SegmentedButton<HouseholdTier>(
                          segments: HouseholdTier.values.map((item) => ButtonSegment(value: item, label: Text(item.label))).toList(),
                          selected: {
                            tier
                          },
                          onSelectionChanged: (value) => setState(() => tier = value.first),
                          showSelectedIcon: false,
                        ),
                        const SizedBox(height: 8),
                        Text(age < 18
                            ? 'Your monthly allowance is randomized between RM150 and RM600.'
                            : widget.controller.engine.incomeSourceDescription),
                        if (age >= 18 && widget.controller.engine.incomeData != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text('Average for ${tier.label} · ${ringgit(widget.controller.engine.incomeData!.averageFor(tier))} per month'),
                          ),
                        const SizedBox(height: 26),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => widget.controller.createPlayer(nameController.text, age, tier),
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: const Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Text('Start household')),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
