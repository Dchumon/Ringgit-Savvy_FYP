part of 'education_screen.dart';

class EducationChoiceScreen extends StatefulWidget {
  const EducationChoiceScreen(
      {super.key, required this.controller, this.actions = const []});
  final GameController controller;
  final List<Widget> actions;

  @override
  State<EducationChoiceScreen> createState() => _EducationChoiceScreenState();
}

class _EducationChoiceScreenState extends State<EducationChoiceScreen> {
  late final previous = widget.controller.player!.education;
  late PartTimeJob? studyJob = widget.controller.player!.partTimeJob;
  late StudyField field = previous.credentialField ?? StudyField.business;
  late LifePath path =
      previous.canContinue ? LifePath.degree : LifePath.diploma;
  LifePath preCourse = LifePath.foundation;
  bool privateInstitution = false,
      parents = false,
      scholarship = false,
      ptptn = false;

  Future<void> _pickShifts({required bool studying}) async {
    final job = await pickPartTime(context,
        player: studying ? null : widget.controller.player, studying: studying);
    if (!mounted || job == null) return;
    if (studying) {
      setState(() => studyJob = job);
    } else {
      widget.controller.setPartTime(job);
    }
  }

  Future<void> _chooseJob() async {
    final player = widget.controller.player!;
    final career = await showCareerPicker(context,
        level: player.careerLevel,
        applicant: player,
        selected: player.careerPath);
    if (career != null && mounted) {
      widget.controller.choosePath(LifePath.working, career: career);
    }
  }

  void _fundingDetails() {
    final s = appStrings(context);
    showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
              scrollable: true,
              title: Text(s.pathDetails),
              content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.eduGameFundingDecisionsAreDrawnOnceAtEnrolment),
                    for (final (name, detail) in [
                      (
                        s.familySupport,
                        s.edu60ChanceCoversTuitionLeftAfterAScholarship
                      ),
                      (
                        s.eduScholarship,
                        s.edu40ChanceCoversHalfOfTuitionThroughoutThe
                      ),
                      (
                        s.adultStudyPtptn,
                        s.edu75ChanceBorrowsOnlyUncoveredTuitionUpTo
                      ),
                    ]) ...[
                      const SizedBox(height: 16),
                      Text(name, style: Theme.of(context).textTheme.titleSmall),
                      Text(detail),
                    ],
                  ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(s.closeCareerPopup))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final graduate = player.education.path == LifePath.graduated;
    final s = appStrings(context);
    final theme = Theme.of(context);
    final jobOnly = graduate && !previous.canContinue;
    final working = jobOnly || path == LifePath.working;
    final sector = path.privateOnly || privateInstitution;
    final loan = ptptn && path.allowsLoan(sector, workStudy: false);
    final routes = [
      if (previous.canEnrol(LifePath.diploma, alongsideWork: false))
        LifePath.diploma,
      if (previous.credential == null) preCourse,
      if (previous.canEnrol(LifePath.degree, alongsideWork: false))
        LifePath.degree,
      LifePath.working
    ];
    final plan = Education(
      path: path,
      privateInstitution: sector,
      field: path.hasField ? field : null,
      terms: EducationTerms.forRoute(path, sector,
          field: field, previous: previous),
      parentsPay: parents,
      scholarship: scholarship,
      ptptn: loan,
    );
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(graduate ? s.eduGraduation : s.eduYourNextStepAt18,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800))),
        centerTitle: true,
        actions: widget.actions,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
        child: Center(
            child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: LayoutBuilder(builder: (context, box) {
            final size =
                box.maxWidth / MediaQuery.textScalerOf(context).scale(14) * 14;
            final wide = size >= 800;
            final compact = size < 610;
            final choices =
                Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final option in routes) ...[
                if (option != routes.first) SizedBox(width: compact ? 7 : 16),
                Expanded(
                    child: _PathChoice(
                        option: option,
                        selected: option == path,
                        compact: compact,
                        terms: EducationTerms.forRoute(
                            option, option.privateOnly || privateInstitution,
                            field: field, previous: previous),
                        onTap: () => setState(() => path = option))),
              ]
            ]);
            final header = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (graduate && previous.credential != null)
                    Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                            '${translate(context, Education.programmeName(previous.credential!))} · ${s.eduContinue}',
                            style: theme.textTheme.titleMedium,
                            textAlign: TextAlign.center)),
                  IntrinsicHeight(child: choices),
                  if (!previous.canPursueDegree)
                    Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.lock_outline,
                                  size: 16, color: theme.colorScheme.primary),
                              const SizedBox(width: 6),
                              Flexible(
                                  child: Text(s.eduDegreeLocked,
                                      style: theme.textTheme.bodySmall)),
                            ])),
                ]);
            if (working) {
              return Column(children: [
                if (!jobOnly) header,
                const SizedBox(height: 20),
                ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Card.outlined(
                        margin: EdgeInsets.zero,
                        child: Padding(
                            padding: const EdgeInsets.all(22),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Center(
                                      child: _PathArt(
                                          graduate
                                              ? LifePath.degree
                                              : LifePath.working,
                                          size: 100)),
                                  const SizedBox(height: 12),
                                  Text(
                                      graduate
                                          ? s.eduYourProgrammeIsCompleteChooseAnOccupationTo
                                          : s.pathJobHint,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.titleMedium),
                                  const SizedBox(height: 20),
                                  FilledButton.icon(
                                      onPressed: _chooseJob,
                                      icon: const Icon(Icons.work_outline),
                                      label: Text(s.eduChooseAnOccupation,
                                          textAlign: TextAlign.center)),
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                      onPressed: () =>
                                          _pickShifts(studying: false),
                                      icon: const Icon(Icons.schedule),
                                      label: Text(s.pickPartTime,
                                          textAlign: TextAlign.center)),
                                ])))),
              ]);
            }
            final settings = _studyOptions(plan, s, player.age);
            final summary = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CareerOutlook(player: player, plan: plan),
                  const SizedBox(height: 10),
                  _MonthPreview(
                      age: player.age,
                      plan: plan,
                      job: studyJob,
                      onEnrol: () => widget.controller.choosePath(path,
                          field: field,
                          privateInstitution: sector,
                          parents: parents,
                          scholarship: scholarship,
                          ptptn: loan,
                          studyJob: studyJob))
                ]);
            return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  SizedBox(height: compact ? 12 : 20),
                  if (wide)
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 11, child: settings),
                          const SizedBox(width: 20),
                          Expanded(flex: 9, child: summary),
                        ])
                  else ...[settings, const SizedBox(height: 14), summary],
                ]);
          }),
        )),
      )),
    );
  }

  Widget _studyOptions(Education plan, AppLocalizations s, int age) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title =
        theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800);
    return Card.outlined(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (path.preUniversity) ...[
              Wrap(spacing: 8, children: [
                for (final course in [LifePath.foundation, LifePath.aLevels])
                  ChoiceChip(
                      label: Text(
                          translate(context, Education.programmeName(course))),
                      selected: course == path,
                      onSelected: (_) =>
                          setState(() => path = preCourse = course))
              ]),
              const SizedBox(height: 8),
            ] else
              _FieldSelector(
                  plan: plan,
                  previous: previous,
                  onChanged: (v) => setState(() => field = v)),
            if (path.privateOnly)
              Text(s.eduALevelPrivate)
            else ...[
              Text(s.adultStudyInstitution, style: title),
              const SizedBox(height: 10),
              SegmentedButton<bool>(
                expandedInsets: EdgeInsets.zero,
                style: const ButtonStyle(visualDensity: VisualDensity.compact),
                segments: [
                  ButtonSegment(value: false, label: Text(s.adultStudyPublic)),
                  ButtonSegment(value: true, label: Text(s.adultStudyPrivate)),
                ],
                selected: {privateInstitution},
                onSelectionChanged: (selection) =>
                    setState(() => privateInstitution = selection.single),
              ),
            ],
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: _FeeStat(s.pathTotal, ringgit(plan.programmeTotal))),
              const SizedBox(width: 12),
              Expanded(
                  child:
                      _FeeStat(s.pathMonthly, ringgit(plan.monthlyFee(age)))),
            ]),
            const Divider(height: 24),
            Row(children: [
              Expanded(child: Text(s.adultStudyFunding, style: title)),
              IconButton(
                  tooltip: s.pathDetails,
                  onPressed: _fundingDetails,
                  icon: Icon(Icons.info_outline_rounded,
                      color: colors.primary, size: 21)),
            ]),
            _AidRow(
                label: s.familySupport,
                hint: s.pathSupport,
                percent: 60,
                selected: parents,
                onChanged: (v) => setState(() => parents = v)),
            _AidRow(
                label: s.eduScholarship,
                hint: s.pathAward,
                percent: 40,
                selected: scholarship,
                term: GlossaryTerm.scholarship,
                onChanged: (v) => setState(() => scholarship = v)),
            if (plan.monthlyLoanLimit == 0)
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(s.eduNoPreLoan, style: theme.textTheme.bodySmall))
            else
              _AidRow(
                  label: s.adultStudyPtptn,
                  hint:
                      '${s.eduFundingLimit} · ${ringgit(plan.monthlyLoanLimit)}',
                  percent: 75,
                  selected: ptptn,
                  term: GlossaryTerm.ptptn,
                  onChanged: (v) => setState(() => ptptn = v)),
            if (plan.ptptn)
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child:
                      Text(s.pathLoanNote, style: theme.textTheme.bodySmall)),
            const Divider(height: 20),
            Row(children: [
              Expanded(
                  child: OutlinedButton.icon(
                      icon: const Icon(Icons.schedule_rounded, size: 19),
                      onPressed: () => _pickShifts(studying: true),
                      label: AppText(studyJob?.label ?? s.pickPartTime,
                          textAlign: TextAlign.center))),
              if (studyJob != null)
                IconButton(
                    tooltip: s.pathRemove,
                    onPressed: () => setState(() => studyJob = null),
                    icon: const Icon(Icons.close)),
            ]),
            if (studyJob != null)
              Text(s.pathStudyShift,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall),
          ]),
        ));
  }
}

class _FeeStat extends StatelessWidget {
  const _FeeStat(this.label, this.amount);
  final String label, amount;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: t.textTheme.bodySmall),
      Text(amount,
          style:
              t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
    ]);
  }
}

class _AidRow extends StatelessWidget {
  const _AidRow(
      {required this.label,
      required this.hint,
      required this.percent,
      required this.selected,
      required this.onChanged,
      this.term});
  final String label, hint;
  final int percent;
  final bool selected;
  final ValueChanged<bool> onChanged;
  final GlossaryTerm? term;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final colors = t.colorScheme;
    final s = appStrings(context);
    final odds = s.pathOdds(percent);
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Material(
            color: selected
                ? colors.primaryContainer.withValues(alpha: .42)
                : colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(14),
            child: Row(children: [
              Expanded(
                  child: Semantics(
                      checked: selected,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => onChanged(!selected),
                        child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            child: Row(children: [
                              Icon(
                                  selected
                                      ? Icons.check_box_rounded
                                      : Icons.check_box_outline_blank_rounded,
                                  color: selected
                                      ? colors.primary
                                      : colors.onSurfaceVariant,
                                  size: 21),
                              const SizedBox(width: 9),
                              Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Wrap(
                                        spacing: 8,
                                        runSpacing: 3,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(label,
                                              style: t.textTheme.titleSmall
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w800)),
                                          Text(odds,
                                              style: t.textTheme.labelMedium
                                                  ?.copyWith(
                                                      color: colors.primary,
                                                      fontWeight:
                                                          FontWeight.w800)),
                                        ]),
                                    Text(hint,
                                        style: t.textTheme.bodySmall?.copyWith(
                                            color: colors.onSurfaceVariant)),
                                  ])),
                            ])),
                      ))),
              if (term != null) GlossaryInfoButton(term!),
            ])));
  }
}

class _MonthPreview extends StatelessWidget {
  const _MonthPreview(
      {required this.age,
      required this.plan,
      required this.job,
      required this.onEnrol});
  final int age;
  final Education plan;
  final PartTimeJob? job;
  final VoidCallback onEnrol;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final colors = t.colorScheme;
    final s = appStrings(context);
    final pay = job?.monthlyPay ?? 0.0;
    final slip = Payslip.estimate(
        age: age,
        gross: Education.studentAllowance + pay,
        student: true,
        shiftPay: pay);
    final funded = plan.parentsPay || plan.scholarship || plan.ptptn;
    final left = money(slip.takeHome - plan.payable(age));
    final loan = plan.borrowing(age);
    final scholarshipAmount = plan.award(age);
    final noAid = money(slip.takeHome - plan.monthlyFee(age));
    Widget amount(String label, double value, {bool bold = false}) {
      final style = bold
          ? t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)
          : t.textTheme.bodyMedium;
      return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Text(label, style: style)),
            const SizedBox(width: 10),
            Expanded(
                child: Text(ringgit(value),
                    textAlign: TextAlign.end,
                    style: style?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: value < 0 ? colors.error : null))),
          ]));
    }

    return DecoratedBox(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(
                      colors.primary.withValues(alpha: .12), colors.surface),
                  colors.surfaceContainerLow,
                ]),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: colors.primary.withValues(alpha: .22))),
        child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    Icon(Icons.account_balance_wallet_rounded,
                        color: colors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(s.pathBudget,
                            style: t.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800))),
                  ]),
                  if (funded)
                    Text(s.pathConditional, style: t.textTheme.bodySmall),
                  const SizedBox(height: 16),
                  amount(s.pathAllowance, slip.allowance),
                  if (job != null)
                    amount(s.pathShifts, money(slip.takeHome - slip.allowance)),
                  if (scholarshipAmount > 0)
                    amount(s.eduScholarship, scholarshipAmount),
                  if (plan.parentsPay)
                    amount(s.familySupport, plan.family(age)),
                  if (loan > 0) amount(s.pathLoanDraw, loan),
                  amount(s.pathTuition, plan.payable(age), bold: true),
                  const Divider(height: 28),
                  Text(left < 0 ? s.pathShort : s.pathBalance,
                      style: t.textTheme.titleSmall),
                  Semantics(
                      liveRegion: true,
                      child: Text(ringgit(left.abs()),
                          key: const ValueKey('study-remaining'),
                          style: t.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w900,
                              color:
                                  left < 0 ? colors.error : colors.primary))),
                  Text(s.pathBeforeLiving, style: t.textTheme.bodySmall),
                  if (funded) ...[
                    const SizedBox(height: 8),
                    amount(s.pathWithout, noAid),
                    Text(s.pathRules, style: t.textTheme.bodySmall),
                  ],
                  const SizedBox(height: 22),
                  FilledButton.icon(
                      style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 50)),
                      onPressed: onEnrol,
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                      label: Text(s.pathEnrol)),
                ])));
  }
}

class _PathChoice extends StatelessWidget {
  const _PathChoice(
      {required this.option,
      required this.selected,
      required this.compact,
      required this.terms,
      required this.onTap});
  final LifePath option;
  final bool selected, compact;
  final EducationTerms? terms;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final colors = t.colorScheme;
    final (label, short, tint) = switch (option) {
      LifePath.foundation || LifePath.aLevels => (
          s.eduPreU,
          s.eduPreUShort,
          const Color(0xff4195c9)
        ),
      LifePath.diploma => (
          s.eduCollegeDiploma,
          s.pathDiploma,
          const Color(0xff179d82)
        ),
      LifePath.degree => (
          s.eduUniversityDegree,
          s.pathDegree,
          const Color(0xff8270dc)
        ),
      _ => (s.eduFindAJob, s.pathWork, const Color(0xffe99432)),
    };
    final terms = this.terms;
    final icon = _PathArt(option, size: compact ? 50 : 76);
    final text = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(compact ? short : label,
              textAlign: compact ? TextAlign.center : TextAlign.start,
              style:
                  (compact ? t.textTheme.labelLarge : t.textTheme.titleMedium)
                      ?.copyWith(fontWeight: FontWeight.w800)),
          Text(
              textAlign: compact ? TextAlign.center : TextAlign.start,
              terms == null ? s.pathEarning : s.adultStudyMonths(terms.months),
              style: t.textTheme.bodySmall),
        ]);
    return Semantics(
        selected: selected,
        button: true,
        child: Material(
            color: Color.alphaBlend(
                tint.withValues(alpha: selected ? .19 : .075), colors.surface),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                    color: selected ? colors.primary : colors.outlineVariant,
                    width: selected ? 2 : 1)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
                onTap: onTap,
                child: Stack(alignment: Alignment.center, children: [
                  Padding(
                      padding: compact
                          ? const EdgeInsets.fromLTRB(3, 12, 3, 10)
                          : const EdgeInsets.fromLTRB(10, 12, 24, 12),
                      child: compact
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [icon, text])
                          : Row(children: [
                              icon,
                              const SizedBox(width: 8),
                              Expanded(child: text)
                            ])),
                  Positioned(
                      top: 6,
                      right: 6,
                      child: Icon(
                          selected ? Icons.check_circle : Icons.circle_outlined,
                          size: compact ? 16 : 19,
                          color: selected ? colors.primary : colors.outline)),
                ]))));
  }
}

class _PathArt extends StatelessWidget {
  const _PathArt(this.path, {required this.size});
  final LifePath path;
  final double size;
  @override
  Widget build(BuildContext context) => SizedBox.square(
      dimension: size, child: CustomPaint(painter: _PathPainter(path)));
}

/// Small vector badges stay sharp across desktop and phone pixel densities.
class _PathPainter extends CustomPainter {
  const _PathPainter(this.path);
  final LifePath path;
  @override
  bool shouldRepaint(_PathPainter oldDelegate) => path != oldDelegate.path;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final brush = Paint()
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    const ink = Color(0xff253652),
        paper = Color(0xfffff6d9),
        gold = Color(0xffffc459);
    void draw(Path shape, Color fill, {bool outline = true}) {
      canvas.drawPath(
          shape,
          brush
            ..style = PaintingStyle.fill
            ..color = fill);
      if (outline) {
        canvas.drawPath(
            shape,
            brush
              ..style = PaintingStyle.stroke
              ..color = ink
              ..strokeWidth = 3);
      }
    }

    void box(double x, double y, double w, double h, double r, Color fill,
            {bool outline = true}) =>
        draw(
            Path()
              ..addRRect(RRect.fromRectAndRadius(
                  Rect.fromLTWH(x, y, w, h), Radius.circular(r))),
            fill,
            outline: outline);
    void star(double x, double y, double radius, Color color) {
      final a = radius * .29;
      draw(
          Path()
            ..moveTo(x, y - radius)
            ..lineTo(x + a, y - a)
            ..lineTo(x + radius, y)
            ..lineTo(x + a, y + a)
            ..lineTo(x, y + radius)
            ..lineTo(x - a, y + a)
            ..lineTo(x - radius, y)
            ..lineTo(x - a, y - a)
            ..close(),
          color,
          outline: false);
    }

    box(14, 81, 72, 6, 4, const Color(0x24253652), outline: false);
    star(13, 24, 10, gold);
    star(84, 13, 7, const Color(0xff58beac));
    switch (path) {
      case LifePath.foundation:
      case LifePath.aLevels:
        box(15, 25, 70, 53, 6, const Color(0xff599ed4));
        box(19, 19, 31, 52, 5, paper);
        box(50, 19, 31, 52, 5, paper);
        for (final y in [31.0, 41.0, 51.0]) {
          box(25, y, 19, 3, 2, const Color(0xff599ed4), outline: false);
          box(56, y, 19, 3, 2, const Color(0xff599ed4), outline: false);
        }
        star(79, 63, 15, gold);
      case LifePath.diploma:
        box(14, 57, 70, 22, 6, const Color(0xff48b99c));
        box(24, 62, 60, 12, 4, paper);
        box(21, 39, 68, 20, 5, gold);
        box(21, 43, 59, 12, 4, paper);
        draw(
            Path()
              ..moveTo(32, 44)
              ..lineTo(44, 44)
              ..lineTo(44, 64)
              ..lineTo(38, 59)
              ..lineTo(32, 64)
              ..close(),
            const Color(0xfff07c64));
        canvas.save();
        canvas.translate(51, 28);
        canvas.rotate(-.25);
        box(-27, -9, 54, 18, 8, paper);
        box(-5, -10, 10, 20, 2, const Color(0xffff8266));
        box(-6, -2, 12, 12, 6, gold);
        canvas.restore();
      case LifePath.degree:
        canvas.save();
        canvas.translate(50, 50);
        canvas.rotate(-.12);
        draw(
            Path()
              ..moveTo(-27, -4)
              ..lineTo(-27, 17)
              ..quadraticBezierTo(0, 36, 27, 17)
              ..lineTo(27, -4)
              ..close(),
            const Color(0xff7c70d7));
        draw(
            Path()
              ..moveTo(-42, -10)
              ..lineTo(0, -29)
              ..lineTo(42, -10)
              ..lineTo(0, 9)
              ..close(),
            const Color(0xff464687));
        canvas.drawPath(
            Path()
              ..moveTo(0, -10)
              ..lineTo(35, -3)
              ..lineTo(35, 17),
            brush
              ..color = gold
              ..strokeWidth = 4);
        box(-5, -14, 10, 8, 4, gold);
        box(30, 14, 10, 18, 5, gold);
        canvas.restore();
        star(15, 76, 9, const Color(0xff9b83ef));
      default:
        box(33, 21, 34, 21, 7, const Color(0xffce7647));
        box(40, 28, 20, 12, 2, paper);
        box(14, 35, 72, 44, 8, const Color(0xffdb7844));
        box(12, 33, 76, 26, 7, const Color(0xffffb464));
        box(42, 51, 16, 14, 3, gold);
        box(47, 55, 6, 5, 2, ink, outline: false);
    }
  }
}
