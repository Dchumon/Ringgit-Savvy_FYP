import 'package:flutter/material.dart';
import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'career_picker.dart';

class EducationProfile extends StatelessWidget {
  const EducationProfile(
      {super.key, required this.player, required this.onSchoolChanged});
  final ValueChanged<bool> onSchoolChanged;
  final PlayerState player;

  @override
  Widget build(BuildContext context) {
    final plan = player.education;
    String tr(String value) => translate(context, value);
    String amount(String label, double value) =>
        '${tr(label)} · ${ringgit(value)}';
    String status(bool approved) => tr(approved ? 'Approved' : 'Declined');
    final lines = [
      '${tr('Age')} ${player.age} · ${12 - plan.birthdayMonths} ${tr('months until birthday')}',
      if (player.isMinor || plan.studying) ...[
        '${tr(plan.stage(player.age))} · ${tr(plan.privateInstitution ? 'Private institution' : 'Public institution')}',
        amount('Annual tuition estimate', plan.monthlyFee(player.age) * 12),
        if (player.isMinor)
          amount('Annual tuition covered by family',
              plan.monthlyFee(player.age) * 12),
      ],
      if (plan.path == LifePath.working && plan.monthsStudied > 0)
        '${tr('Graduation')} · ${tr(plan.monthsStudied == 24 ? 'College diploma' : 'University degree')}',
      if (plan.studying) ...[
        '${tr('Study months completed')} · ${plan.monthsStudied}/${plan.duration}',
        for (final request in plan.applications)
          switch (request) {
            'parents' => '${tr('Family support')} · ${status(plan.parentsPay)}',
            'scholarship' =>
              '${tr('Scholarship')} · ${status(plan.scholarship)}',
            _ => ['PTPTN', status(plan.ptptn)].join(' · '),
          },
        amount('Monthly scholarship', plan.award(player.age)),
        amount('Monthly family payment', plan.family(player.age)),
        amount('Monthly PTPTN draw', plan.borrowing(player.age)),
        amount('Monthly tuition you pay', plan.payable(player.age)),
      ],
      if (plan.debt > 0) amount('PTPTN balance', plan.debt),
      if (plan.repayment > 0) amount('PTPTN repayment', plan.repayment),
    ];
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: ListTile(
          leading: const Icon(Icons.school_outlined),
          title: AppText(player.isMinor || plan.studying
              ? 'Education profile'
              : 'Player profile'),
          subtitle: Text(lines.join('\n')),
          trailing: player.isMinor
              ? Tooltip(
                  message: tr('Private school'),
                  child: Switch(
                      value: plan.privateInstitution,
                      onChanged: onSchoolChanged))
              : null),
    );
  }
}

class EducationChoiceScreen extends StatefulWidget {
  const EducationChoiceScreen({super.key, required this.controller});
  final GameController controller;
  @override
  State<EducationChoiceScreen> createState() => _EducationChoiceScreenState();
}

class _EducationChoiceScreenState extends State<EducationChoiceScreen> {
  LifePath path = LifePath.diploma;
  bool privateInstitution = false,
      parents = false,
      scholarship = false,
      ptptn = false;

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final graduate = player.education.path == LifePath.graduated;
    final plan = Education(path: path, privateInstitution: privateInstitution);
    final working = graduate || path == LifePath.working;
    String tr(String value) => translate(context, value);
    return Scaffold(
      appBar: AppBar(
          title: AppText(graduate ? 'Graduation' : 'Your next step at 18')),
      body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(20), children: [
        if (graduate)
          const AppText(
              'Your programme is complete. Choose an occupation to start earning.')
        else
          Wrap(spacing: 8, children: [
            for (final option in [
              LifePath.diploma,
              LifePath.degree,
              LifePath.working
            ])
              ChoiceChip(
                  label: AppText(switch (option) {
                    LifePath.diploma => 'College diploma',
                    LifePath.degree => 'University degree',
                    _ => 'Find a job',
                  }),
                  selected: option == path,
                  onSelected: (_) => setState(() => path = option)),
          ]),
        if (!working) ...[
          SwitchListTile(
              title: const AppText('Private institution'),
              value: privateInstitution,
              subtitle: AppText(privateInstitution
                  ? 'Private institution'
                  : 'Public institution'),
              onChanged: (v) => setState(() => privateInstitution = v)),
          Text(
              '${tr('Annual tuition estimate')} · ${ringgit(plan.monthlyFee(18) * 12)}'),
          Text('${tr('Programme length in months')} · ${plan.duration}'),
          Text(
              '${tr('Monthly tuition before funding')} · ${ringgit(plan.monthlyFee(18))}'),
          const AppText(
              'Student living allowance is RM900 per month. Tuition is settled monthly.'),
          const Divider(),
          const AppText(
              'Game funding decisions are drawn once at enrolment. Fees and approval odds are simulation settings.'),
          CheckboxListTile(
              title: const AppText('Request family support'),
              subtitle: const AppText(
                  '60% chance. Covers tuition left after a scholarship.'),
              value: parents,
              onChanged: (v) => setState(() => parents = v!)),
          CheckboxListTile(
              title: const AppText('Apply for a scholarship'),
              subtitle: const AppText(
                  '40% chance. Covers half of tuition throughout the programme.'),
              value: scholarship,
              onChanged: (v) => setState(() => scholarship = v!)),
          CheckboxListTile(
              title: const AppText('Apply for simulated PTPTN'),
              subtitle: const AppText(
                  '75% chance. Borrows only uncovered tuition up to the programme limit. Repay up to RM150 monthly once working, interest-free in this game.'),
              value: ptptn,
              onChanged: (v) => setState(() => ptptn = v!)),
        ],
        FilledButton(
            onPressed: () async {
              if (working) {
                final career = await showCareerPicker(context,
                    tier: player.tier, selected: player.careerPath);
                if (career != null && mounted) {
                  widget.controller
                      .choosePath(LifePath.working, career: career);
                }
              } else {
                widget.controller.choosePath(path,
                    privateInstitution: privateInstitution,
                    parents: parents,
                    scholarship: scholarship,
                    ptptn: ptptn);
              }
            },
            child: AppText(working
                ? 'Choose an occupation'
                : 'Enrol and see funding decisions')),
      ])),
    );
  }
}
