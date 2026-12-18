import 'package:flutter/material.dart';
import '../avatars.dart';
import '../localization.dart';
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
          semanticLabel: translate(context, GameAvatar.resolve(id).label));
}

class AvatarPicker extends StatelessWidget {
  const AvatarPicker(
      {super.key, required this.selected, required this.onChanged, this.title});
  final String? title;
  final String selected;
  final ValueChanged<String>? onChanged;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title ?? appStrings(context).avatarPick,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          LayoutBuilder(builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(13) / 13;
            final columns = ((constraints.maxWidth + 8) / (140 * textScale + 8))
                .floor()
                .clamp(1, 4);
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final avatar in GameAvatar.all)
                  SizedBox(
                    width: (constraints.maxWidth - (columns - 1) * 8) / columns,
                    child: Semantics(
                      selected: selected == avatar.id,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: selected == avatar.id
                              ? Theme.of(context).colorScheme.primaryContainer
                              : null,
                          side: BorderSide(
                              width: selected == avatar.id ? 2 : 1,
                              color: selected == avatar.id
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                      .colorScheme
                                      .outlineVariant),
                        ),
                        onPressed: onChanged == null
                            ? null
                            : () => onChanged!(avatar.id),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Stack(children: [
                              Center(
                                  child: ExcludeSemantics(
                                      child: AvatarPortrait(
                                          id: avatar.id,
                                          size: title != null && columns == 4
                                              ? 80
                                              : 68))),
                              if (selected == avatar.id)
                                const Positioned(
                                    right: 2,
                                    top: 0,
                                    child: Icon(Icons.check_circle, size: 18)),
                            ]),
                            const SizedBox(height: 5),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                  minHeight: 13 * 1.35 * 2 * textScale),
                              child: Center(
                                  child: Text(
                                translate(context, avatar.label),
                                textAlign: TextAlign.center,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                  letterSpacing: 0.1,
                                ),
                              )),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }),
          const SizedBox(height: 12),
          OutlinedButton.icon(
              onPressed: onChanged == null
                  ? null
                  : () => onChanged!(GameAvatar.randomId()),
              icon: const Icon(Icons.shuffle),
              label: Text(appStrings(context).avatarRandom)),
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
                title: Text(appStrings(context).avatarEdit),
                content: SizedBox(
                    width: 600,
                    child: SingleChildScrollView(
                        child: AvatarPicker(
                            selected: selected,
                            onChanged: (id) => setState(() => selected = id)))),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(appStrings(context).cancel)),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, selected),
                      child: Text(appStrings(context).avatarSave)),
                ],
              )));
  if (result != null && identical(controller.player, original)) {
    controller.setAvatar(result);
  }
}
