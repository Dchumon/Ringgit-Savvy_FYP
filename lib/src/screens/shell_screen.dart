import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../color_theme.dart';
import '../widgets/common.dart';
import 'assets_screen.dart';
import 'budget_screen.dart';
import 'help_screen.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'quests_screen.dart';
import 'shop_screen.dart';

class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final pages = [
      HomeScreen(controller: controller, onEndMonth: () => _endMonth(context)),
      BudgetScreen(controller: controller),
      ShopScreen(controller: controller),
      QuestsScreen(controller: controller),
      AssetsScreen(controller: controller),
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        titleSpacing: 18,
        title: Row(children: [
          Flexible(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Image.asset(
              'assets/images/ringgit_savvy_logo.png',
              width: 100,
              height: 42,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              semanticLabel: 'Ringgit Savvy',
            ),
            Text('Month ${player.month} · ${player.tier.label}', maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelSmall),
          ])),
        ]),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Color theme',
            icon: const Icon(Icons.palette_outlined),
            onSelected: (value) {
              if (value == 'brightness') {
                controller.setTheme(!player.themeDark);
              } else {
                controller.setColorTheme(AppColorTheme.fromJson(value));
              }
            },
            itemBuilder: (context) => [
              for (final theme in AppColorTheme.values)
                CheckedPopupMenuItem<String>(
                  value: theme.name,
                  checked: player.colorTheme == theme,
                  child: Row(children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: theme.swatch,
                        shape: BoxShape.circle,
                        border: Border.all(color: Theme.of(context).colorScheme.outline),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(theme.label),
                  ]),
                ),
              const PopupMenuDivider(),
              CheckedPopupMenuItem<String>(
                value: 'brightness',
                checked: player.themeDark,
                child: const Text('Dark mode'),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Spending history',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => HistoryScreen(controller: controller),
            )),
            icon: const Icon(Icons.history_rounded),
          ),
          PopupMenuButton<String>(
            tooltip: 'Account',
            icon: const Icon(Icons.account_circle_outlined),
            onSelected: (value) {
              if (value == 'leave') controller.leaveSession();
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                enabled: false,
                child: Text(controller.guestMode
                    ? 'Playing as guest'
                    : controller.repository.currentUser?.email ?? 'Account'),
              ),
              PopupMenuItem<String>(
                value: 'leave',
                child: Text(controller.guestMode ? 'Exit guest game' : 'Log out'),
              ),
            ],
          ),
          IconButton(tooltip: 'How to play', onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => HelpScreen(controller: controller))), icon: const Icon(Icons.help_outline_rounded)),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(index: controller.selectedTab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.selectedTab,
        onDestinationSelected: controller.setTab,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.space_dashboard_outlined), selectedIcon: Icon(Icons.space_dashboard_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long_rounded), label: 'Spending'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront_rounded), label: 'Shop'),
          NavigationDestination(icon: Icon(Icons.flag_outlined), selectedIcon: Icon(Icons.flag_rounded), label: 'Quests'),
          NavigationDestination(icon: Icon(Icons.key_outlined), selectedIcon: Icon(Icons.key_rounded), label: 'Assets'),
        ],
      ),
    );
  }

  Future<void> _endMonth(BuildContext context) async {
    if (controller.utilityBillOutstanding > 0) {
      showMessage(context, 'Pay your utility receipt on Home before ending the month.');
      return;
    }
    final result = await controller.endMonth();
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: Icon(result.positive ? Icons.celebration_rounded : Icons.monitor_heart_outlined, size: 44),
        title: Text(result.positive ? 'Month complete!' : 'A difficult month'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          _ResultRow('Health score', '${result.score}/100'),
          _ResultRow('Quests fulfilled', '${result.questsCompleted}'),
          _ResultRow('XP gained', '+${result.xpGained} XP'),
          _ResultRow('Net for the month', ringgit(result.balanceChange)),
          if (result.loanPayments > 0)
            _ResultRow('Loan repayments', ringgit(result.loanPayments)),
          if (result.unmetEssentials.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text('Monthly essential targets still to cover: ${result.unmetEssentials.join(', ')}.'),
          ],
          const Divider(height: 26),
          Text('${result.event.title}: ${result.event.description} (${ringgit(result.event.cost)})'),
          if (result.tierMessage != null) ...[
            const SizedBox(height: 10),
            Text(result.tierMessage!, style: const TextStyle(fontWeight: FontWeight.w800))
          ],
        ]),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Continue'))
        ],
      ),
    );
    if (!context.mounted || controller.player!.bankBalance >= 0) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded, size: 48),
        title: const Text('Game over: bankrupt'),
        content: const Text('Your bank balance fell below RM 0. On your next run, prioritize essentials, track spending against income, and leave room for instalments and emergencies.'),
        actions: [
          FilledButton(
              onPressed: () {
                Navigator.pop(context);
                controller.restart();
              },
              child: const Text('Start again'))
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900))
        ]),
      );
}
