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
              const Text('Could not restore your game'),
              const SizedBox(height: 12),
              Text(controller.restoreError ?? '', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(onPressed: controller.useAccount, child: const Text('Retry loading')),
              TextButton(onPressed: controller.leaveSession, child: const Text('Log out')),
            ]),
          ),
        ),
      );
}
