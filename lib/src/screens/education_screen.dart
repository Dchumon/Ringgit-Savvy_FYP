import 'package:flutter/material.dart';
import '../app.dart';
import '../widgets/part_time_picker.dart';
import '../localization.dart';
import '../glossary.dart';
import 'glossary_screen.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'career_picker.dart';

part 'education_choice.dart';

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
            'Highest qualification', tr(Education.programmeName(credential))),
      if (player.isMinor)
        _EducationDetail(
            'Annual tuition estimate', ringgit(plan.monthlyFee(age) * 12)),
      if (!player.isMinor && hasProgramme)
        _EducationDetail(
            'Programme fee before funding', ringgit(plan.programmeTotal)),
      if (player.isMinor)
        _EducationDetail(
            'Annual tuition covered by family', ringgit(plan.family(age) * 12)),
      if (plan.field case final field?)
        _EducationDetail(appStrings(context).eduField, tr(field.label)),
      if (plan.credentialField case final field?)
        _EducationDetail(appStrings(context).eduFieldSaved, tr(field.label)),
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

class _FieldSelector extends StatelessWidget {
  const _FieldSelector(
      {required this.plan, required this.previous, required this.onChanged});
  final Education plan, previous;
  final ValueChanged<StudyField> onChanged;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DropdownButtonFormField<StudyField>(
        key: ValueKey((plan.path, plan.field)),
        initialValue: plan.field,
        decoration: InputDecoration(
            labelText: s.eduField, border: const OutlineInputBorder()),
        isExpanded: true,
        selectedItemBuilder: (context) => [
          for (final field in StudyField.values)
            Align(
                alignment: Alignment.centerLeft,
                child: Text(translate(context, field.label),
                    maxLines: 1, overflow: TextOverflow.ellipsis))
        ],
        itemHeight: null,
        items: [
          for (final field in StudyField.values)
            DropdownMenuItem(
                value: field,
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(translate(context, field.label)),
                          Text(
                              ringgit(EducationTerms.forRoute(
                                      plan.path, plan.privateInstitution,
                                      field: field, previous: previous)!
                                  .total),
                              style: theme.textTheme.bodySmall)
                        ])))
        ],
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      ),
      if (plan.path == LifePath.diploma && !previous.canPursueMasters)
        Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(s.eduDiplomaCredit, style: theme.textTheme.bodySmall)),
      if (plan.path == LifePath.degree &&
          previous.credential == LifePath.diploma)
        Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
                plan.hasTransfer
                    ? s.eduTransfer
                    : previous.credentialField == null
                        ? s.eduLegacyField
                        : s.eduSwitchField,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.primary))),
      const SizedBox(height: 14),
    ]);
  }
}

class AdultStudyScreen extends StatefulWidget {
  const AdultStudyScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<AdultStudyScreen> createState() => _AdultStudyScreenState();
}

class _AdultStudyScreenState extends State<AdultStudyScreen> {
  late final previous = widget.controller.player!.education;
  late LifePath course =
      previous.canPursueDegree ? LifePath.degree : LifePath.diploma;
  late StudyField field = previous.credentialField ?? StudyField.business;
  EmployerAid employer = EmployerAid.none;
  bool privateInstitution = false, requestEpf = false, loan = false;

  bool _funding = false;
  void _switchStep(bool value) => setState(() => _funding = value);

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
            Text(widget.controller.player!.salaried
                ? strings.adultStudyAlongsideYourJobAndKeepYourSalary
                : widget.controller.player!.partTimeJob == null
                    ? strings.studySeeking
                    : strings.studyShiftsOnly),
            const SizedBox(height: 12),
            Text(strings.eduGameFundingDecisionsAreDrawnOnceAtEnrolment),
            const SizedBox(height: 12),
            Text(widget.controller.player!.salaried
                ? strings.adultEmployerSupportHasA60ApprovalChanceAnd
                : strings.studyEmployerLocked),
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
    final masters = course == LifePath.masters;
    final sector = course.privateOnly || privateInstitution;
    final eligibleLoan =
        player.age <= 45 && course.allowsLoan(sector, workStudy: true);
    final eligibleEpf =
        !course.preUniversity && player.age < 55 && education.epfBalance > 0;
    final preview = Education(
      path: course,
      privateInstitution: sector,
      field: course.hasField ? field : null,
      terms: EducationTerms.forRoute(course, sector,
          field: field, previous: education),
      workStudy: true,
      employer: player.salaried ? employer : EmployerAid.none,
      epfBalance: education.epfBalance,
      epfApproved: eligibleEpf && requestEpf,
      ptptn: eligibleLoan && loan,
    );
    final s = appStrings(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title =
        theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700);
    final hint =
        theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    final routes = [
      if (education.credential == null) ...[
        LifePath.foundation,
        LifePath.aLevels
      ],
      LifePath.diploma,
      LifePath.degree,
      LifePath.masters
    ];
    Widget details(String label, List<Widget> children) => ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: 12),
          shape: const Border(),
          leading: const Icon(Icons.lock_outline_rounded, size: 18),
          title: Text(label, style: theme.textTheme.labelLarge),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        );
    final programme = <Widget>[
      Wrap(spacing: 8, runSpacing: 5, children: [
        for (final option in routes)
          if (education.canEnrol(option, alongsideWork: true))
            ChoiceChip(
                label:
                    Text(translate(context, Education.programmeName(option))),
                selected: course == option,
                onSelected: (_) => setState(() => course = option)),
      ]),
      if (!education.canPursueMasters)
        details(s.studyEntry, [
          if (!education.canPursueDegree) Text(s.eduDegreeLocked),
          Text('${s.adultMastersDegree} · ${s.adultStudyMastersLocked}'),
        ]),
      const SizedBox(height: 16),
      if (course.hasField)
        _FieldSelector(
            plan: preview,
            previous: education,
            onChanged: (v) => setState(() => field = v)),
      if (course.privateOnly)
        Text(s.eduALevelPrivate)
      else ...[
        Text(s.adultStudyInstitution, style: title),
        const SizedBox(height: 8),
        SegmentedButton<bool>(
          expandedInsets: EdgeInsets.zero,
          segments: [
            ButtonSegment(value: false, label: Text(s.adultStudyPublic)),
            ButtonSegment(value: true, label: Text(s.adultStudyPrivate)),
          ],
          selected: {privateInstitution},
          onSelectionChanged: (v) =>
              setState(() => privateInstitution = v.single),
        ),
      ],
    ];
    final funding = <Widget>[
      Text(s.studyOptional, style: hint),
      const SizedBox(height: 8),
      if (!player.salaried)
        Text(s.studyEmployerLocked, style: title)
      else ...[
        GlossaryLabel(s.adultStudyEmployer, GlossaryTerm.employer),
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (final option in EmployerAid.values)
            ChoiceChip(
                label: Text(switch (option) {
                  EmployerAid.none => s.adultStudyNoAid,
                  EmployerAid.sponsorship => s.adultStudySponsorship,
                  EmployerAid.reimbursement => s.adultStudyReimbursement,
                }),
                selected: employer == option,
                onSelected: (_) => setState(() => employer = option)),
        ]),
        const SizedBox(height: 6),
        Text(s.adultStudyEmployerTerms, style: hint),
        if (employer != EmployerAid.none)
          Text(
              employer == EmployerAid.sponsorship
                  ? s.adultStudySponsorshipTiming
                  : s.adultStudyReimbursementTiming,
              style: title),
      ],
      const SizedBox(height: 20),
      if (course.preUniversity)
        Text(player.salaried ? s.eduPreWorkAid : s.studySelfPay, style: hint)
      else ...[
        if (eligibleEpf || eligibleLoan) Text(s.studyOther, style: title),
        const SizedBox(height: 6),
        if (eligibleEpf)
          _AidRow(
              label: s.adultKWSPEducationWithdrawal,
              hint: '${s.studySavings} · ${ringgit(education.epfBalance)}',
              percent: 85,
              term: GlossaryTerm.epf,
              selected: requestEpf,
              onChanged: (value) => setState(() => requestEpf = value)),
        if (eligibleLoan)
          _AidRow(
              label: s.adultStudyPtptn,
              hint:
                  '${s.eduFundingLimit} · ${ringgit(preview.monthlyLoanLimit)}',
              percent: 75,
              term: GlossaryTerm.ptptn,
              selected: loan,
              onChanged: (value) => setState(() => loan = value)),
        if (!eligibleEpf || !eligibleLoan)
          details(s.studyUnavailable, [
            if (!eligibleEpf)
              Text(
                  '${s.adultKWSPEducationWithdrawal} · ${player.age >= 55 ? s.adultStudyEpfAgeLimit : s.adultStudyNoEpfSavings}'),
            if (!eligibleLoan)
              Text(
                  '${s.adultStudyPtptn} · ${player.age > 45 ? s.adultStudyLoanAgeLimit : s.adultStudyLoanMastersLimit}'),
          ])
      ]
    ];
    final choices =
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        _PathArt(masters ? LifePath.degree : course, size: 52),
        const SizedBox(width: 12),
        Expanded(
            child: Text(_funding ? s.studyFundingTitle : s.studyChoose,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800))),
      ]),
      const SizedBox(height: 14),
      ...(_funding ? funding : programme),
    ]);
    final summary =
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _TuitionPreview(plan: preview, player: player, funding: _funding),
      if (_funding) ...[
        const SizedBox(height: 10),
        Text(s.adultStudyFundingAtEnrolment,
            textAlign: TextAlign.center, style: hint),
      ],
      const SizedBox(height: 12),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size(0, 50)),
        onPressed: !_funding
            ? () => _switchStep(true)
            : !education.canEnrol(course, alongsideWork: true)
                ? null
                : () {
                    widget.controller.startAdultStudy(course,
                        field: field,
                        privateInstitution: sector,
                        requestEpf: preview.epfApproved,
                        employer: preview.employer,
                        requestLoan: preview.ptptn);
                    Navigator.pop(context);
                  },
        icon:
            Icon(_funding ? Icons.check_rounded : Icons.arrow_forward_rounded),
        iconAlignment: IconAlignment.end,
        label: Text(_funding ? s.adultStudyEnrol : s.studyToFunding),
      ),
      if (_funding)
        TextButton.icon(
            onPressed: () => _switchStep(false),
            icon: const Icon(Icons.arrow_back_rounded),
            label: Text(s.setupBack))
      else
        CareerOutlook(player: player, plan: preview),
    ]);
    final planner = LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= 800 &&
          MediaQuery.textScalerOf(context).scale(14) <= 18;
      return Card.outlined(
          margin: EdgeInsets.zero,
          child: Padding(
              padding: EdgeInsets.all(wide ? 28 : 16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _StudySteps(funding: _funding),
                    const SizedBox(height: 22),
                    if (wide)
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 6, child: choices),
                            const SizedBox(width: 32),
                            Expanded(flex: 5, child: summary),
                          ])
                    else ...[choices, const SizedBox(height: 18), summary],
                  ])));
    });
    return PopScope(
        canPop: !_funding,
        onPopInvokedWithResult: (popped, result) {
          if (!popped && _funding) _switchStep(false);
        },
        child: Scaffold(
            appBar: AppBar(
                leading: _funding
                    ? BackButton(onPressed: () => _switchStep(false))
                    : null,
                title: Text(s.studyPlanTitle),
                actions: [
                  IconButton(
                      tooltip: s.adultStudyRulesTitle,
                      onPressed: _showStudyRules,
                      icon: const Icon(Icons.help_outline_rounded))
                ]),
            body: SafeArea(
                child: SingleChildScrollView(
                    key: ValueKey(_funding),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 16),
                    child: Center(
                        child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 920),
                            child: planner))))));
  }
}

class _StudySteps extends StatelessWidget {
  const _StudySteps({required this.funding});
  final bool funding;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    Widget step(String label, int number,
            {required bool active, bool done = false}) =>
        Semantics(
            selected: active,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              CircleAvatar(
                  radius: 14,
                  backgroundColor: active ? c.primary : c.secondaryContainer,
                  foregroundColor:
                      active ? c.onPrimary : c.onSecondaryContainer,
                  child: done
                      ? const Icon(Icons.check, size: 17)
                      : Text('$number',
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold))),
              const SizedBox(width: 7),
              Flexible(
                  child: Text(label,
                      style: t.textTheme.labelLarge?.copyWith(
                          color: active ? c.primary : c.onSurfaceVariant,
                          fontWeight:
                              active ? FontWeight.w800 : FontWeight.w500))),
            ]));
    return Row(children: [
      Flexible(
          child:
              step(s.adultStudyProgramme, 1, active: !funding, done: funding)),
      const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.chevron_right_rounded, size: 18)),
      Flexible(child: step(s.adultStudyFunding, 2, active: funding)),
    ]);
  }
}

class _TuitionPreview extends StatelessWidget {
  const _TuitionPreview(
      {required this.plan, required this.player, required this.funding});
  final Education plan;
  final PlayerState player;
  int get age => player.age;
  final bool funding;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final detail = t.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant);
    final funded = funding &&
        (plan.epfApproved || plan.ptptn || plan.employer != EmployerAid.none);
    final loan = plan.borrowing(age);
    final fee = plan.monthlyFee(age);
    final share = plan.employerShare(age);
    final savings = plan.withdrawal(age);
    Widget line(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 8),
          Expanded(
              child: Text(value,
                  textAlign: TextAlign.end,
                  style: t.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold))),
        ]));
    return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color:
                Color.alphaBlend(c.primary.withValues(alpha: .075), c.surface),
            borderRadius: BorderRadius.circular(18)),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (funding) ...[
            AppText(Education.programmeName(plan.path),
                style: t.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800)),
            Text(
                [
                  if (plan.field case final f?) translate(context, f.label),
                  plan.privateInstitution
                      ? s.adultStudyPrivate
                      : s.adultStudyPublic
                ].join(' · '),
                style: detail),
            const Divider(height: 22),
          ],
          Text(funded ? s.studyDue : s.studyFullFee,
              style: t.textTheme.labelLarge),
          Text(ringgit(funded ? plan.payable(age) : fee),
              style: t.textTheme.headlineMedium
                  ?.copyWith(color: c.primary, fontWeight: FontWeight.w900)),
          if (funded) ...[
            Text(s.pathConditional, style: detail),
            const SizedBox(height: 10),
            line(s.studyNoSupport, ringgit(fee)),
            if (share > 0)
              line(
                  plan.employer == EmployerAid.reimbursement
                      ? s.studyRefund
                      : s.studyEmployer,
                  ringgit(share)),
            if (savings > 0) line(s.studySavings, ringgit(savings)),
            if (loan > 0) line(s.pathLoanDraw, ringgit(loan)),
            if (plan.ptptn) Text(s.studyLoanNote, style: detail),
            const Divider(height: 22),
          ] else
            const SizedBox(height: 10),
          line(s.pathTotal, ringgit(plan.programmeTotal)),
          line(s.adultStudyDuration, s.adultStudyMonths(plan.duration)),
          Text(s.eduLivingCostsSeparate, style: detail),
          const Divider(height: 20),
          Row(children: [
            Icon(Icons.work_outline_rounded, size: 18, color: c.primary),
            const SizedBox(width: 8),
            Expanded(
                child: Text(
                    player.salaried
                        ? s.studyWork
                        : player.partTimeJob != null
                            ? s.studyShiftsOnly
                            : s.studySeeking,
                    style: t.textTheme.labelLarge)),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            Icon(Icons.bolt_rounded,
                size: 18,
                color: t.brightness == Brightness.dark
                    ? Colors.amber.shade200
                    : Colors.deepOrange.shade800),
            const SizedBox(width: 8),
            Expanded(
                child: Text(
                    player.salaried || player.partTimeJob != null
                        ? s.pathStudyShift
                        : s.studySeekingStress,
                    style: t.textTheme.labelLarge)),
          ])
        ]));
  }
}
