import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';

class CloudRestoreScreen extends StatelessWidget {
  const CloudRestoreScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              LanguageButton(onSelected: controller.setLanguage),
              const AppText('Could not restore your game'),
              const SizedBox(height: 12),
              AppText(controller.restoreError ?? '', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(onPressed: controller.useAccount, child: const AppText('Retry loading')),
              TextButton(onPressed: controller.leaveSession, child: const AppText('Log out')),
            ]),
          ),
        ),
      );
}
