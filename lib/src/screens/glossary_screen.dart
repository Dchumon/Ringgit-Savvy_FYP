import 'package:flutter/material.dart';

import '../glossary.dart';
import '../localization.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final entries = glossaryEntries(strings)
        .where((entry) => entry.matches(search.text))
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(strings.glossaryTitle)),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 840),
        child: Column(children: [
          Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(strings.glossaryIntro),
                  const SizedBox(height: 12),
                  TextField(
                    controller: search,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: strings.glossarySearch,
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                      suffixIcon: search.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: strings.glossaryClear,
                              icon: const Icon(Icons.clear),
                              onPressed: () => setState(search.clear),
                            ),
                    ),
                  ),
                ],
              )),
          Expanded(
              child: entries.isEmpty
                  ? Center(
                      child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(strings.glossaryEmpty)))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return Card(
                            child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          leading: Icon(Icons.menu_book_rounded,
                              color: Theme.of(context).colorScheme.primary),
                          title: Text(entry.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(entry.meaning),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => showGlossaryTerm(context, entry.term),
                        ));
                      },
                    )),
        ]),
      ))),
    );
  }
}

Future<void> showGlossaryTerm(BuildContext context, GlossaryTerm term) {
  final strings = appStrings(context);
  final entry =
      glossaryEntries(strings).firstWhere((entry) => entry.term == term);
  return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
            title: Text(entry.title),
            scrollable: true,
            content:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(strings.glossaryMeaning,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(entry.meaning),
              const SizedBox(height: 20),
              DecoratedBox(
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: DefaultTextStyle(
                      style: TextStyle(
                          color:
                              Theme.of(context).colorScheme.onPrimaryContainer,
                          fontSize: 14),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(strings.glossaryGame,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 6),
                            Text(entry.game),
                          ]),
                    )),
              ),
            ]),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(strings.glossaryClose))
            ],
          ));
}

class GlossaryInfoButton extends StatelessWidget {
  const GlossaryInfoButton(this.term, {super.key});
  final GlossaryTerm term;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip:
            '${appStrings(context).glossaryExplain}: ${glossaryEntries(appStrings(context)).firstWhere((entry) => entry.term == term).title}',
        icon: const Icon(Icons.info_outline, size: 20),
        onPressed: () => showGlossaryTerm(context, term),
      );
}

class GlossaryLabel extends StatelessWidget {
  const GlossaryLabel(this.label, this.term, {super.key});
  final String label;
  final GlossaryTerm term;

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(child: AppText(label)),
        GlossaryInfoButton(term),
      ]);
}
