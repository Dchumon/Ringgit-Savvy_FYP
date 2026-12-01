import 'package:flutter/material.dart';
import '../avatars.dart';
import '../app.dart';

class AvatarPortrait extends StatelessWidget {
  const AvatarPortrait({super.key, required this.id, this.size = 72});
  final String id;
  final double size;
  @override
  Widget build(BuildContext context) =>
      Image.asset(GameAvatar.resolve(id).asset,
          width: size,
          height: size,
          fit: BoxFit.contain,
          semanticLabel: GameAvatar.resolve(id).label);
}

class AvatarPicker extends StatelessWidget {
  const AvatarPicker(
      {super.key, required this.selected, required this.onChanged});
  final String selected;
  final ValueChanged<String>? onChanged;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Choose your avatar',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          LayoutBuilder(
              builder: (context, constraints) => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final avatar in GameAvatar.all)
                        SizedBox(
                          width: (constraints.maxWidth -
                                  (constraints.maxWidth >= 520 ? 24 : 8)) /
                              (constraints.maxWidth >= 520 ? 4 : 2),
                          child: Semantics(
                            selected: selected == avatar.id,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.all(8),
                                backgroundColor: selected == avatar.id
                                    ? Theme.of(context)
                                        .colorScheme
                                        .primaryContainer
                                    : null,
                                side: BorderSide(
                                    color: selected == avatar.id
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context)
                                            .colorScheme
                                            .outline),
                              ),
                              onPressed: onChanged == null
                                  ? null
                                  : () => onChanged!(avatar.id),
                              child: Column(children: [
                                AvatarPortrait(id: avatar.id),
                                Text(avatar.label, textAlign: TextAlign.center),
                                if (selected == avatar.id)
                                  const Icon(Icons.check_circle, size: 20),
                              ]),
                            ),
                          ),
                        ),
                    ],
                  )),
          const SizedBox(height: 12),
          OutlinedButton.icon(
              onPressed: onChanged == null
                  ? null
                  : () => onChanged!(GameAvatar.randomId()),
              icon: const Icon(Icons.shuffle),
              label: const Text('Randomise avatar')),
        ],
      );
}

Future<void> editAvatar(BuildContext context, GameController controller) async {
  final original = controller.player;
  if (original == null) return;
  var selected = original.avatarId;
  final result = await showDialog<String>(
      context: context,
      builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
                title: const Text('Edit profile appearance'),
                content: SizedBox(
                    width: 600,
                    child: SingleChildScrollView(
                        child: AvatarPicker(
                            selected: selected,
                            onChanged: (id) => setState(() => selected = id)))),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel')),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, selected),
                      child: const Text('Save')),
                ],
              )));
  if (result != null && identical(controller.player, original)) {
    controller.setAvatar(result);
  }
}
