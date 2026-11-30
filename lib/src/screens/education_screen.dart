import 'package:flutter/material.dart';
import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'career_picker.dart';

class EducationProfile extends StatelessWidget {
  const EducationProfile(
      {super.key,
      required this.player,
      required this.onSchoolChanged,
      this.actions = const []});
  final List<Widget> actions;
  final ValueChanged<bool> onSchoolChanged;
  final PlayerState player;

  @override
  Widget build(BuildContext context) {
    final plan = player.education;
    final age = player.age;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasProgramme = player.isMinor || plan.studying || plan.paused;
    final stage = plan.stage(age);
    final institution =
        plan.privateInstitution ? 'Private institution' : 'Public institution';
    String tr(String value) => translate(context, value);

    final profile = <Widget>[
      if (plan.credential case final credential?)
        _EducationDetail(
            'Highest qualification', Education.programmeName(credential)),
      if (hasProgramme && !plan.paused)
        _EducationDetail(
            'Annual tuition estimate', ringgit(plan.monthlyFee(age) * 12)),
      if (player.isMinor)
        _EducationDetail(
            'Annual tuition covered by family', ringgit(plan.family(age) * 12)),
      if (plan.credential case final credential?)
        _EducationDetail('Graduation', tr(Education.programmeName(credential))),
      if (!player.isMinor && !plan.fullTimeStudent)
        _EducationDetail('KWSP education savings', ringgit(plan.epfBalance)),
      if (plan.debt > 0) _EducationDetail('PTPTN balance', ringgit(plan.debt)),
      if (plan.repayment > 0)
        _EducationDetail('PTPTN repayment', ringgit(plan.repayment)),
      if (plan.refundDue > 0)
        _EducationDetail(
            'Employer reimbursement due this month', ringgit(plan.refundDue)),
    ];

    final funding = <Widget>[];
    if (plan.studying) {
      for (final request in plan.applications) {
        final (label, approved, amount) = switch (request) {
          'parents' => ('Family support', plan.parentsPay, plan.family(age)),
          'scholarship' => ('Scholarship', plan.scholarship, plan.award(age)),
          'epf' => (
              'KWSP education withdrawal',
              plan.epfApproved,
              plan.withdrawal(age)
            ),
          'sponsorship' => (
              'Employer sponsorship',
              plan.employer != EmployerAid.none,
              plan.employerShare(age)
            ),
          'reimbursement' => (
              'Employer reimbursement next month',
              plan.employer != EmployerAid.none,
              plan.employerShare(age)
            ),
          _ => ('Monthly PTPTN draw', plan.ptptn, plan.borrowing(age)),
        };
        funding
            .add(_EducationDetail(label, ringgit(amount), approved: approved));
      }
    }

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Icon(Icons.school_outlined, color: colors.primary),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hasProgramme)
                          AppText('Education profile',
                              style: theme.textTheme.labelLarge
                                  ?.copyWith(color: colors.onPrimaryContainer)),
                        AppText(hasProgramme ? stage : 'Education profile',
                            style: theme.textTheme.titleLarge?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.w800)),
                        if (hasProgramme)
                          AppText(institution,
                              style:
                                  TextStyle(color: colors.onPrimaryContainer)),
                      ],
                    ),
                  ),
                  if (player.isMinor)
                    Tooltip(
                      message: tr('Private school'),
                      child: Switch(
                          value: plan.privateInstitution,
                          onChanged: onSchoolChanged),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (plan.studying || plan.paused) ...[
                  _EducationDetail(
                      plan.paused ? 'Studies paused' : 'Study months completed',
                      '${plan.monthsStudied} / ${plan.duration}'),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: (plan.monthsStudied / plan.duration).clamp(0.0, 1.0),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                    semanticsLabel: tr('Study months completed'),
                  ),
                ],
                if (profile.isNotEmpty || plan.studying) ...[
                  const SizedBox(height: 14),
                  LayoutBuilder(builder: (context, constraints) {
                    final summary = Column(children: profile);
                    if (!plan.studying) return summary;
                    final payment = Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                              color: colors.secondaryContainer,
                              borderRadius: BorderRadius.circular(14)),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: _EducationDetail('Monthly tuition you pay',
                                ringgit(plan.payable(age)),
                                emphasized: true),
                          ),
                        ),
                        if (funding.isNotEmpty) const SizedBox(height: 8),
                        ...funding,
                      ],
                    );
                    if (profile.isEmpty) return payment;
                    if (constraints.maxWidth < 640) {
                      return Column(children: [
                        payment,
                        const Divider(height: 24),
                        summary
                      ]);
                    }
                    return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: summary),
                          const SizedBox(width: 24),
                          Expanded(child: payment),
                        ]);
                  }),
                ],
                if (actions.isNotEmpty) ...[
                  const Divider(height: 24),
                  ...actions,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EducationDetail extends StatelessWidget {
  const _EducationDetail(this.label, this.value,
      {this.approved, this.emphasized = false});

  final String label;
  final String value;
  final bool? approved;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(label,
                    style: emphasized
                        ? TextStyle(color: colors.onSecondaryContainer)
                        : null),
                if (approved case final accepted?)
                  AppText(accepted ? 'Approved' : 'Declined',
                      style: theme.textTheme.labelMedium?.copyWith(
                          color: accepted ? colors.primary : colors.error)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value,
                textAlign: TextAlign.end,
                style: (emphasized
                        ? theme.textTheme.titleMedium
                        : theme.textTheme.bodyMedium)
                    ?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: emphasized
                      ? colors.onSecondaryContainer
                      : colors.onSurface,
                )),
          ),
        ],
      ),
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
                    level: player.careerLevel, selected: player.careerPath);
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

class AdultStudyScreen extends StatefulWidget {
  const AdultStudyScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<AdultStudyScreen> createState() => _AdultStudyScreenState();
}

class _AdultStudyScreenState extends State<AdultStudyScreen> {
  LifePath course = LifePath.degree;
  EmployerAid employer = EmployerAid.none;
  bool privateInstitution = false, requestEpf = false, loan = false;

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final education = player.education;
    final preview =
        Education(path: course, privateInstitution: privateInstitution);
    final canPursueMasters = education.canPursueMasters;
    final masters = course == LifePath.masters;
    final eligibleLoan = player.age <= 45 && !(masters && privateInstitution);
    final eligibleEpf = player.age < 55 && education.epfBalance > 0;
    String tr(String label) => translate(context, label);
    return Scaffold(
      appBar: AppBar(title: const AppText('Pursue tertiary studies')),
      body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(20), children: [
        const AppText(
            'Study alongside your job and keep your salary. Pausing keeps your completed months and funding decisions.'),
        Wrap(spacing: 8, children: [
          for (final option in [LifePath.degree, LifePath.masters])
            ChoiceChip(
                label: AppText(Education.programmeName(option)),
                selected: course == option,
                onSelected: option == LifePath.masters && !canPursueMasters
                    ? null
                    : (_) => setState(() => course = option)),
        ]),
        if (!canPursueMasters)
          const AppText(
              'Complete a university degree to unlock master’s studies.'),
        SwitchListTile(
            title: AppText(privateInstitution
                ? 'Private institution'
                : 'Public institution'),
            value: privateInstitution,
            onChanged: (v) => setState(() => privateInstitution = v)),
        Text('${tr('Programme length in months')} · ${preview.duration}'),
        Text(
            '${tr('Monthly tuition before funding')} · ${ringgit(preview.monthlyFee(player.age))}'),
        const Divider(),
        const AppText(
            'Game funding decisions are drawn once at enrolment. Fees and approval odds are simulation settings.'),
        const AppText(
            'Employer support has a 60% approval chance and covers half the fee. Sponsorship pays immediately. Reimbursement returns your advance the following month.'),
        Wrap(spacing: 8, children: [
          for (final option in EmployerAid.values)
            ChoiceChip(
                label: AppText(switch (option) {
                  EmployerAid.none => 'No employer support',
                  EmployerAid.sponsorship => 'Employer sponsorship',
                  EmployerAid.reimbursement => 'Employer reimbursement',
                }),
                selected: employer == option,
                onSelected: (_) => setState(() => employer = option)),
        ]),
        CheckboxListTile(
            title: const AppText('KWSP education withdrawal'),
            subtitle: Text(
                '${tr('85% approval before age 55. Uses your available KWSP savings after employer support.')}\n${tr('KWSP education savings')} · ${ringgit(education.epfBalance)}'),
            value: eligibleEpf && requestEpf,
            onChanged:
                eligibleEpf ? (v) => setState(() => requestEpf = v!) : null),
        CheckboxListTile(
            title: const AppText('Apply for simulated PTPTN'),
            subtitle: const AppText(
                '75% approval through age 45. Covers remaining fees up to the loan cap. Master’s funding requires a public university.'),
            value: eligibleLoan && loan,
            onChanged: eligibleLoan ? (v) => setState(() => loan = v!) : null),
        FilledButton(
            onPressed: masters && !canPursueMasters
                ? null
                : () {
                    widget.controller.startAdultStudy(course,
                        privateInstitution: privateInstitution,
                        requestEpf: eligibleEpf && requestEpf,
                        employer: employer,
                        requestLoan: eligibleLoan && loan);
                    Navigator.pop(context);
                  },
            child: const AppText('Enrol and see funding decisions')),
      ])),
    );
  }
}
