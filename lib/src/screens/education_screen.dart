import 'package:flutter/material.dart';
import '../app.dart';
import '../widgets/part_time_picker.dart';
import '../localization.dart';
import '../glossary.dart';
import 'glossary_screen.dart';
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
      if (player.isMinor)
        _EducationDetail(
            'Annual tuition estimate', ringgit(plan.monthlyFee(age) * 12)),
      if (!player.isMinor && hasProgramme)
        _EducationDetail(
            'Programme fee before funding', ringgit(plan.programmeTotal)),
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
  const EducationChoiceScreen(
      {super.key, required this.controller, this.actions = const []});
  final GameController controller;
  final List<Widget> actions;
  @override
  State<EducationChoiceScreen> createState() => _EducationChoiceScreenState();
}

class _EducationChoiceScreenState extends State<EducationChoiceScreen> {
  PartTimeJob? studyJob;
  LifePath path = LifePath.diploma;
  bool privateInstitution = false,
      parents = false,
      scholarship = false,
      ptptn = false;

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final graduate = player.education.path == LifePath.graduated;
    final plan = Education(
      path: path,
      privateInstitution: privateInstitution,
      terms: EducationTerms.forRoute(path, privateInstitution),
      parentsPay: parents,
      scholarship: scholarship,
      ptptn: ptptn,
    );
    final working = graduate || path == LifePath.working;
    return Scaffold(
      appBar: AppBar(
          title: AppText(graduate ? 'Graduation' : 'Your next step at 18'),
          actions: widget.actions),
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
          _TuitionPreview(plan: plan, age: 18),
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
              title: const GlossaryLabel(
                  'Apply for a scholarship', GlossaryTerm.scholarship),
              subtitle: const AppText(
                  '40% chance. Covers half of tuition throughout the programme.'),
              value: scholarship,
              onChanged: (v) => setState(() => scholarship = v!)),
          CheckboxListTile(
              title: const GlossaryLabel(
                  'Apply for simulated PTPTN', GlossaryTerm.ptptn),
              subtitle: const AppText(
                  '75% chance. Borrows only uncovered tuition up to the programme limit. Repay up to RM150 monthly once working, interest-free in this game.'),
              value: ptptn,
              onChanged: (v) => setState(() => ptptn = v!)),
        ],
        if (player.age >= 18) ...[
          OutlinedButton.icon(
              icon: const Icon(Icons.schedule),
              onPressed: () async {
                final job = await pickPartTime(context,
                    player: working ? player : null, studying: !working);
                if (!mounted || job == null) return;
                if (working) {
                  widget.controller.setPartTime(job);
                } else {
                  setState(() => studyJob = job);
                }
              },
              label: AppText(!working && studyJob != null
                  ? studyJob!.label
                  : 'Choose part-time work')),
          if (!working) Text(appStrings(context).alongsideStudy),
          if (!working && studyJob != null)
            TextButton(
                onPressed: () => setState(() => studyJob = null),
                child:
                    Text(MaterialLocalizations.of(context).cancelButtonLabel)),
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
                    ptptn: ptptn,
                    studyJob: studyJob);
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

  void _showStudyRules() {
    final strings = appStrings(context);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.adultStudyRulesTitle),
        scrollable: true,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(strings.adultStudyAlongsideYourJobAndKeepYourSalary),
            const SizedBox(height: 12),
            Text(strings.eduGameFundingDecisionsAreDrawnOnceAtEnrolment),
            const SizedBox(height: 12),
            Text(strings.adultEmployerSupportHasA60ApprovalChanceAnd),
            const SizedBox(height: 12),
            Text(strings.adult85ApprovalBeforeAge55UsesYourAvailable),
            const SizedBox(height: 12),
            Text(strings.adult75ApprovalThroughAge45CoversRemainingFees),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(strings.closeCareerPopup),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final education = player.education;
    final canPursueMasters = education.canPursueMasters;
    final masters = course == LifePath.masters;
    final eligibleLoan = player.age <= 45 && !(masters && privateInstitution);
    final eligibleEpf = player.age < 55 && education.epfBalance > 0;
    final preview = Education(
      path: course,
      privateInstitution: privateInstitution,
      terms: EducationTerms.forRoute(course, privateInstitution),
      workStudy: true,
      employer: employer,
      epfBalance: education.epfBalance,
      epfApproved: eligibleEpf && requestEpf,
      ptptn: eligibleLoan && loan,
    );
    final strings = appStrings(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final supportingStyle =
        theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    final programme = _StudyPanel(
      icon: Icons.school_outlined,
      title: strings.adultStudyProgramme,
      children: [
        Text(strings.adultStudySalary, style: supportingStyle), Text("+2 ${translate(context, 'Stress')} / ${translate(context, 'Month')}"),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            ChoiceChip(
              label: Text(strings.eduCollegeDiploma),
              selected: course == LifePath.diploma,
              onSelected: (_) => setState(() => course = LifePath.diploma),
            ),
            ChoiceChip(
              label: Text(strings.eduUniversityDegree),
              selected: course == LifePath.degree,
              onSelected: (_) => setState(() => course = LifePath.degree),
            ),
            ChoiceChip(
              avatar: canPursueMasters
                  ? null
                  : const Icon(Icons.lock_outline, size: 16),
              label: Text(strings.adultMastersDegree),
              selected: masters,
              onSelected: canPursueMasters
                  ? (_) => setState(() => course = LifePath.masters)
                  : null,
            ),
          ],
        ),
        if (!canPursueMasters)
          Text(strings.adultStudyMastersLocked, style: supportingStyle),
        const SizedBox(height: 16),
        Text(strings.adultStudyInstitution, style: theme.textTheme.titleSmall),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            ChoiceChip(
              label: Text(strings.adultStudyPublic),
              selected: !privateInstitution,
              onSelected: (_) => setState(() => privateInstitution = false),
            ),
            ChoiceChip(
              label: Text(strings.adultStudyPrivate),
              selected: privateInstitution,
              onSelected: (_) => setState(() => privateInstitution = true),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _TuitionPreview(plan: preview, age: player.age),
      ],
    );
    final funding = _StudyPanel(
      icon: Icons.account_balance_wallet_outlined,
      title: strings.adultStudyFunding,
      trailing: IconButton(
        tooltip: strings.adultStudyRulesTitle,
        onPressed: _showStudyRules,
        icon: const Icon(Icons.info_outline),
      ),
      children: [
        GlossaryLabel(strings.adultStudyEmployer, GlossaryTerm.employer),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final option in EmployerAid.values)
              ChoiceChip(
                label: Text(switch (option) {
                  EmployerAid.none => strings.adultStudyNoAid,
                  EmployerAid.sponsorship => strings.adultStudySponsorship,
                  EmployerAid.reimbursement => strings.adultStudyReimbursement,
                }),
                selected: employer == option,
                onSelected: (_) => setState(() => employer = option),
              ),
          ],
        ),
        Text(strings.adultStudyEmployerTerms, style: supportingStyle),
        if (employer != EmployerAid.none)
          Text(
            employer == EmployerAid.sponsorship
                ? strings.adultStudySponsorshipTiming
                : strings.adultStudyReimbursementTiming,
            style: supportingStyle,
          ),
        const Divider(height: 24),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          secondary: const Icon(Icons.savings_outlined),
          title: GlossaryLabel(
              strings.adultKWSPEducationWithdrawal, GlossaryTerm.epf),
          subtitle: Text(
            eligibleEpf
                ? strings.adultStudyEpfSummary(ringgit(education.epfBalance))
                : player.age >= 55
                    ? strings.adultStudyEpfAgeLimit
                    : strings.adultStudyNoEpfSavings,
          ),
          value: eligibleEpf && requestEpf,
          onChanged: eligibleEpf
              ? (value) => setState(() => requestEpf = value!)
              : null,
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          secondary: const Icon(Icons.account_balance_outlined),
          title: GlossaryLabel(strings.adultStudyPtptn, GlossaryTerm.ptptn),
          subtitle: Text(
            eligibleLoan
                ? strings.adultStudyLoanSummary
                : player.age > 45
                    ? strings.adultStudyLoanAgeLimit
                    : strings.adultStudyLoanMastersLimit,
          ),
          value: eligibleLoan && loan,
          onChanged:
              eligibleLoan ? (value) => setState(() => loan = value!) : null,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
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
          style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
          icon: const Icon(Icons.arrow_forward),
          iconAlignment: IconAlignment.end,
          label: Text(strings.adultStudyEnrol),
        ),
        const SizedBox(height: 6),
        Text(
          strings.adultStudyFundingAtEnrolment,
          style: supportingStyle,
          textAlign: TextAlign.center,
        ),
      ],
    );
    return Scaffold(
      appBar: AppBar(title: Text(strings.pursueTertiaryStudies)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 840) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        programme,
                        const SizedBox(height: 16),
                        funding
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 9, child: programme),
                      const SizedBox(width: 20),
                      Expanded(flex: 11, child: funding),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StudyPanel extends StatelessWidget {
  const _StudyPanel({
    required this.icon,
    required this.title,
    required this.children,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Icon(icon, color: colors.onSecondaryContainer),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                if (trailing case final action?) action,
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _TuitionPreview extends StatelessWidget {
  const _TuitionPreview({required this.plan, required this.age});

  final Education plan;
  final int age;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final theme = Theme.of(context);
    final supportingStyle = theme.textTheme.bodySmall
        ?.copyWith(color: theme.colorScheme.onPrimaryContainer);
    final loan = plan.borrowing(age);
    final remaining = plan.uncovered(age) - loan;
    final upfront = plan.payable(age);
    final aidSelected = plan.parentsPay ||
        plan.scholarship ||
        plan.ptptn ||
        plan.epfApproved ||
        plan.employer != EmployerAid.none;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 24,
              runSpacing: 12,
              children: [
                _StudyMetric(
                  label: strings.eduProgrammeTotal,
                  value: ringgit(plan.programmeTotal),
                ),
                _StudyMetric(
                  label: strings.eduMonthlyTuitionBeforeFunding,
                  value: ringgit(plan.monthlyFee(age)),
                ),
                _StudyMetric(
                  label: strings.adultStudyDuration,
                  value: strings.adultStudyMonths(plan.duration),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(strings.eduLivingCostsSeparate, style: supportingStyle),
            if (aidSelected) ...[
              const Divider(),
              Text(strings.eduEstimatedAfterFunding(ringgit(remaining)),
                  style: supportingStyle),
              if (upfront - remaining > .005)
                Text(strings.eduTuitionUpfront(ringgit(upfront)),
                    style: supportingStyle),
              if (loan > 0)
                Text(strings.eduEstimatedLoanDraw(ringgit(loan)),
                    style: supportingStyle),
            ],
          ],
        ),
      ),
    );
  }
}

class _StudyMetric extends StatelessWidget {
  const _StudyMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelMedium?.copyWith(color: color)),
        const SizedBox(height: 2),
        Text(value,
            style: theme.textTheme.titleLarge
                ?.copyWith(color: color, fontWeight: FontWeight.w800)),
      ],
    );
  }
}
