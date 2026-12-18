import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../localization.dart';

const releaseVersion = '6.5';
const _seenKey = 'ringgitSavvy.lastReleaseSeen';

void openReleaseNotes(BuildContext context) {
  Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ReleaseNotesScreen()));
}

// Only the main game mounts this gate. Practice households use their own shell.
class ReleaseGate extends StatefulWidget {
  const ReleaseGate({super.key, required this.ready, required this.child});
  final bool ready;
  final Widget child;

  @override
  State<ReleaseGate> createState() => _ReleaseGateState();
}

class _ReleaseGateState extends State<ReleaseGate> {
  bool _checking = false;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final current = ModalRoute.isCurrentOf(context) == true;
    if (widget.ready && current && !_checking && !_done) {
      _checking = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
    }
    return widget.child;
  }

  Future<void> _announce() async {
    SharedPreferences? prefs;
    try {
      prefs = await SharedPreferences.getInstance();
      _done = prefs.getString(_seenKey) == releaseVersion;
    } catch (_) {
      // Keep the in-session guard when browser storage is unavailable.
    }
    _checking = false;
    if (!mounted ||
        _done ||
        !widget.ready ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    _done = true;
    final result = showDialog<bool>(
        context: context, builder: (_) => const _Announcement());
    try {
      await prefs?.setString(_seenKey, releaseVersion);
    } catch (_) {
      // A preference failure must never block the game.
    }
    if (await result == true && mounted) openReleaseNotes(context);
  }
}

typedef _Entry = ({
  IconData icon,
  MaterialColor tone,
  String category,
  String title,
  String body
});
List<_Entry> _latest(AppLocalizations s) => [
      (
        icon: Icons.groups_rounded,
        tone: Colors.teal,
        category: s.releaseDesign,
        title: s.setupPolish,
        body: s.setupRelease
      ),
      (
        icon: Icons.help_rounded,
        tone: Colors.indigo,
        category: s.releaseDesign,
        title: s.centreTitle,
        body: s.centreRelease
      ),
      (
        icon: Icons.account_balance_rounded,
        tone: Colors.teal,
        category: s.releaseNew,
        title: s.bankRelease,
        body: s.bankNew
      ),
      (
        icon: Icons.savings_rounded,
        tone: Colors.orange,
        category: s.releaseNew,
        title: s.bankAtm,
        body: s.bankRules
      ),
    ];

List<_Entry> _previous(AppLocalizations s) => [
      (
        icon: Icons.lightbulb_outline_rounded,
        tone: Colors.orange,
        category: s.releaseNew,
        title: s.insightsRelease,
        body: s.insightsReleaseBody
      ),
      (
        icon: Icons.receipt_long_rounded,
        tone: Colors.deepPurple,
        category: s.releaseDesign,
        title: s.releaseSpending,
        body: s.releaseSpendingBody
      ),
      (
        icon: Icons.account_balance_wallet_outlined,
        tone: Colors.teal,
        category: s.releaseFix,
        title: s.releaseBankruptcy,
        body: s.releaseBankruptcyBody
      ),
      (
        icon: Icons.restart_alt_rounded,
        tone: Colors.blue,
        category: s.releaseDesign,
        title: s.releaseRestart,
        body: s.releaseRestartBody
      ),
    ];

class _Note extends StatelessWidget {
  const _Note(this.entry, {this.compact = false});
  final _Entry entry;
  final bool compact;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final accent = dark ? entry.tone.shade200 : entry.tone.shade800;
    final tint = Color.alphaBlend(
        accent.withValues(alpha: dark ? 0.15 : 0.09), t.colorScheme.surface);
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: tint, borderRadius: BorderRadius.circular(14)),
              child: Icon(entry.icon, color: accent, size: 26)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                if (!compact) ...[
                  Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(
                          color: tint, borderRadius: BorderRadius.circular(14)),
                      child: Text(entry.category,
                          style: t.textTheme.labelMedium?.copyWith(
                              color: accent, fontWeight: FontWeight.bold))),
                  const SizedBox(height: 5)
                ],
                Text(entry.title,
                    style: t.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
                Text(entry.body,
                    style: t.textTheme.bodyMedium
                        ?.copyWith(color: t.colorScheme.onSurfaceVariant)),
              ]))
        ]));
  }
}

class _Announcement extends StatelessWidget {
  const _Announcement();
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        constraints: const BoxConstraints(maxWidth: 440),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(alignment: Alignment.topRight, children: [
            Center(
                child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Transform.rotate(
                        angle: -.18,
                        child: Icon(Icons.campaign_rounded,
                            size: 56, color: t.colorScheme.primary)))),
            const CloseButton(),
          ]),
          Flexible(
              child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(children: [
                    Text(s.releaseTitle,
                        textAlign: TextAlign.center,
                        style: t.textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900)),
                    Text(
                        '${s.releaseVersion} $releaseVersion  ·  ${s.releaseDate}',
                        textAlign: TextAlign.center,
                        style: t.textTheme.labelLarge
                            ?.copyWith(color: t.colorScheme.primary)),
                    const SizedBox(height: 6),
                    for (final note in _latest(s)) _Note(note, compact: true),
                    SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(s.releaseDismiss))),
                    TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(s.releaseAll)),
                    const SizedBox(height: 8),
                  ])))
        ]));
  }
}

class ReleaseNotesScreen extends StatelessWidget {
  const ReleaseNotesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final history = [
      (
        '6.4F',
        Icons.receipt_long_rounded,
        s.releaseSpending,
        _previous(s).map((entry) => entry.body).join('\n\n')
      ),
      (
        '6.3',
        Icons.history_rounded,
        s.releaseHistory,
        [s.releaseHistoryBody, s.releaseLoansBody, s.releaseStudyBody].join(' ')
      ),
      ('6.2', Icons.balance_rounded, s.releaseBalance, s.releaseStress),
      (
        '6.1',
        Icons.flight_takeoff_rounded,
        s.releaseAirport,
        s.releaseAirportBody
      ),
      ('6.0', Icons.school_rounded, s.releasePaths, s.releasePathsBody),
    ];
    final entries = _latest(s);
    return Scaffold(
        appBar: AppBar(title: Text(s.releaseTitle)),
        body: SafeArea(
            child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                        children: [
                          Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                  color: c.primaryContainer,
                                  borderRadius: BorderRadius.circular(22)),
                              child: Row(children: [
                                Expanded(
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                      Chip(
                                          backgroundColor: c.primary,
                                          side: BorderSide.none,
                                          label: Text(s.releaseLatest,
                                              style: TextStyle(
                                                  color: c.onPrimary,
                                                  fontWeight:
                                                      FontWeight.bold))),
                                      Text(
                                          '${s.releaseVersion} $releaseVersion',
                                          style: t.textTheme.headlineSmall
                                              ?.copyWith(
                                                  color: c.onPrimaryContainer,
                                                  fontWeight: FontWeight.w900)),
                                      Text(s.releaseDate,
                                          style: TextStyle(
                                              color: c.onPrimaryContainer)),
                                    ])),
                                Transform.rotate(
                                    angle: .12,
                                    child: Icon(Icons.event_available_rounded,
                                        color: c.primary, size: 54)),
                              ])),
                          const SizedBox(height: 12),
                          Card(
                              margin: EdgeInsets.zero,
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 4),
                                  child: Column(children: [
                                    for (final note in entries) ...[
                                      if (note != entries.first)
                                        const Divider(height: 1),
                                      _Note(note)
                                    ]
                                  ]))),
                          const SizedBox(height: 22),
                          Text(s.releaseRecent,
                              style: t.textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w800)),
                          for (final (version, icon, title, body) in history)
                            Card(
                                margin: const EdgeInsets.only(top: 10),
                                child: ExpansionTile(
                                    shape: const Border(),
                                    leading: Icon(icon, color: c.primary),
                                    title: Text('$version  ·  $title',
                                        style: t.textTheme.titleMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold)),
                                    expandedCrossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    childrenPadding: const EdgeInsets.fromLTRB(
                                        16, 0, 16, 18),
                                    children: [
                                      _ReleaseSummary(
                                          date: DateTime(2026, 12,
                                              version == '6.4F' ? 17 : 16),
                                          body: body),
                                    ])),
                          const SizedBox(height: 16),
                          const _Archive(),
                        ])))));
  }
}

class _ReleaseSummary extends StatelessWidget {
  const _ReleaseSummary({required this.date, required this.body});
  final DateTime date;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(MaterialLocalizations.of(context).formatFullDate(date),
          style: theme.textTheme.labelMedium
              ?.copyWith(color: theme.colorScheme.primary)),
      const SizedBox(height: 4),
      Text(body),
    ]);
  }
}

class _Archive extends StatelessWidget {
  const _Archive();

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final dec15 = DateTime(2026, 12, 15);
    final sections = [
      (
        '5.x',
        s.archiveMoney,
        Icons.receipt_long_rounded,
        [
          ('5.6', DateTime(2026, 12, 16), s.releasePrices, s.releasePricesBody),
          ('5.5', dec15, s.releaseStability, s.releaseStabilityBody),
          ('5.4', dec15, s.releaseLessons, s.releaseLessonsBody),
          ('5.3', dec15, s.releaseCover, s.releaseCoverBody),
          ('5.2', dec15, s.paySlip, s.releasePayslipBody),
          ('5.1', dec15, s.releaseDining, s.releaseDiningBody),
        ]
      ),
      (
        '4.x',
        s.archiveHousehold,
        Icons.groups_rounded,
        [
          ('4.0C', dec15, s.releasePerformance, s.releasePerformanceBody),
          ('4.0B', dec15, s.releaseSetup, s.releaseSetupBody),
          ('4.0A', dec15, s.releaseBudget, s.releaseBudgetBody),
        ]
      ),
      (
        '3.x',
        s.archiveHome,
        Icons.home_rounded,
        [
          ('3.1', dec15, s.releaseMood, s.releaseMoodBody),
          ('3.0', dec15, s.releaseScene, s.releaseSceneBody),
        ]
      ),
      (
        '2.x',
        s.archiveTown,
        Icons.storefront_rounded,
        [
          ('2.1 + 2.3', dec15, s.releaseShops, s.releaseShopsBody),
          ('2.0', dec15, s.releaseChoices, s.releaseChoicesBody),
        ]
      ),
      (
        '1.x',
        s.releaseQuests,
        Icons.emoji_events_rounded,
        [
          ('1.0', DateTime(2026, 12, 14), s.releaseQuests, s.releaseQuestsBody),
        ]
      ),
    ];
    return Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        child: ExpansionTile(
            key: const PageStorageKey('release-archive'),
            leading: Icon(Icons.inventory_2_outlined, color: c.primary),
            title: Text(s.releaseArchive,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800)),
            subtitle: const Text('1.0 – 5.6'),
            collapsedBackgroundColor: c.primaryContainer.withValues(alpha: .35),
            backgroundColor: c.primaryContainer.withValues(alpha: .35),
            shape: const Border(),
            children: [
              for (final (series, topic, icon, notes) in sections)
                ExpansionTile(
                  key: PageStorageKey('archive-$series'),
                  backgroundColor: c.surface,
                  collapsedBackgroundColor: c.surface,
                  shape: const Border(),
                  leading: Icon(icon, color: c.primary),
                  title: Text('${s.releaseVersion} $series',
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  subtitle: Text(topic),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                  expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (version, date, title, body) in notes) ...[
                      const Divider(height: 24),
                      Text('$version · $title',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 3),
                      _ReleaseSummary(date: date, body: body),
                    ],
                  ],
                )
            ]));
  }
}
