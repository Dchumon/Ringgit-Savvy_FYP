import 'dart:math' as math;

enum LifePath { working, deciding, diploma, degree, masters, graduated }

enum EmployerAid { none, sponsorship, reimbursement }

/// Fixed programme terms saved at enrolment so later changes do not reprice it.
class EducationTerms {
  const EducationTerms(this.totalCents, this.months);

  final int totalCents;
  final int months;

  double get total => totalCents / 100;

  static EducationTerms? forRoute(LifePath course, bool privateInstitution) =>
      switch ((course, privateInstitution)) {
        (LifePath.diploma, false) => const EducationTerms(120000, 36),
        (LifePath.diploma, true) => const EducationTerms(2000000, 24),
        (LifePath.degree, false) => const EducationTerms(954000, 36),
        (LifePath.degree, true) => const EducationTerms(3840000, 36),
        (LifePath.masters, false) => const EducationTerms(1066000, 18),
        (LifePath.masters, true) => const EducationTerms(2100000, 24),
        _ => null,
      };

  double paymentFor(int monthsStudied) {
    if (monthsStudied >= months) return 0;
    final instalment = (totalCents / months).round();
    return (monthsStudied == months - 1
            ? totalCents - instalment * (months - 1)
            : instalment) /
        100;
  }

  Map<String, int> toJson() => {'totalCents': totalCents, 'months': months};

  static EducationTerms? fromJson(Object? data) {
    if (data case {'totalCents': final int total, 'months': final int months}
        when total > 0 && months > 0) {
      return EducationTerms(total, months);
    }
    return null;
  }
}

class Education {
  const Education({
    this.workStudy = false,
    this.paused = false,
    this.credential,
    this.epfBalance = 0,
    this.epfApproved = false,
    this.employer = EmployerAid.none,
    this.refundDue = 0,
    this.path = LifePath.working,
    this.privateInstitution = false,
    this.parentsPay = false,
    this.scholarship = false,
    this.ptptn = false,
    this.applications = const [],
    this.monthsStudied = 0,
    this.debt = 0,
    this.birthdayMonths = 0,
    this.terms,
  });

  final bool workStudy, paused, epfApproved;
  final LifePath? credential;
  final EmployerAid employer;
  final double epfBalance, refundDue;
  final LifePath path;
  final bool privateInstitution, parentsPay, scholarship, ptptn;
  final int monthsStudied, birthdayMonths;
  final double debt;
  final List<String> applications;
  final EducationTerms? terms;

  bool get studying =>
      !paused &&
      (path == LifePath.diploma ||
          path == LifePath.degree ||
          path == LifePath.masters);
  bool get fullTimeStudent => studying && !workStudy;
  static String programmeName(LifePath course) => switch (course) {
        LifePath.diploma => 'College diploma',
        LifePath.masters => 'Master’s degree',
        _ => 'University degree',
      };
  bool get canPursueMasters =>
      credential == LifePath.degree || credential == LifePath.masters;

  bool get needsChoice =>
      path == LifePath.deciding || path == LifePath.graduated;
  int get duration => terms?.months ?? (path == LifePath.degree ? 36 : 24);
  double get programmeTotal => terms?.total ?? _legacyMonthlyFee * duration;

  double get _legacyMonthlyFee => switch (path) {
        LifePath.masters => privateInstitution ? 1500 : 550,
        LifePath.diploma => privateInstitution ? 800 : 100,
        LifePath.degree => privateInstitution ? 1100 : 250,
        _ => 0,
      };

  String stage(int age) {
    if (age < 7) return 'Kindergarten';
    if (age < 13) return 'Primary school';
    if (age < 18) return 'Secondary school';
    return programmeName(path);
  }

  double monthlyFee(int age) {
    if (age < 18) {
      if (!privateInstitution) return 0;
      if (age < 7) return 500;
      if (age < 13) return 1000 + (age - 7) * 25;
      return 1500 + (age - 13) * 50;
    }
    if (!studying) return 0;
    return terms?.paymentFor(monthsStudied) ?? _legacyMonthlyFee;
  }

  double _halfFee(int age) => (monthlyFee(age) * 50).round() / 100;

  double award(int age) => studying && scholarship ? _halfFee(age) : 0;
  double family(int age) =>
      age < 18 || parentsPay ? monthlyFee(age) - award(age) : 0;
  double employerShare(int age) =>
      workStudy && employer != EmployerAid.none ? _halfFee(age) : 0;

  double withdrawal(int age) => workStudy && epfApproved && age < 55
      ? math.min(epfBalance, monthlyFee(age) - employerShare(age))
      : 0;

  double uncovered(int age) =>
      monthlyFee(age) -
      award(age) -
      family(age) -
      employerShare(age) -
      withdrawal(age);

  double borrowing(int age) {
    if (!studying || !ptptn) return 0;
    final annualCap = path == LifePath.diploma
        ? (privateInstitution ? 6800 : 4750)
        : workStudy
            ? (path == LifePath.masters
                ? 9500
                : privateInstitution
                    ? 5470
                    : 6180)
            : (privateInstitution ? 13600 : 6180);
    return math.min(uncovered(age), (annualCap * 100 ~/ 12) / 100);
  }

  double payable(int age) =>
      uncovered(age) -
      borrowing(age) +
      (employer == EmployerAid.reimbursement ? employerShare(age) : 0);
  double get repayment =>
      (path == LifePath.working || paused) ? math.min(150, debt) : 0;

  Education withdraw() => copyWith(
        path: LifePath.working,
        workStudy: false,
        paused: false,
        monthsStudied: 0,
        parentsPay: false,
        scholarship: false,
        ptptn: false,
        epfApproved: false,
        employer: EmployerAid.none,
        applications: const [],
        clearTerms: true,
      );

  Education copyWith(
          {LifePath? path,
          LifePath? credential,
          bool? workStudy,
          bool? paused,
          double? epfBalance,
          bool? epfApproved,
          EmployerAid? employer,
          double? refundDue,
          bool? privateInstitution,
          bool? parentsPay,
          bool? scholarship,
          bool? ptptn,
          int? monthsStudied,
          double? debt,
          int? birthdayMonths,
          List<String>? applications,
          EducationTerms? terms,
          bool clearTerms = false}) =>
      Education(
          credential: credential ?? this.credential,
          workStudy: workStudy ?? this.workStudy,
          paused: paused ?? this.paused,
          epfBalance: epfBalance ?? this.epfBalance,
          epfApproved: epfApproved ?? this.epfApproved,
          employer: employer ?? this.employer,
          refundDue: refundDue ?? this.refundDue,
          applications: applications ?? this.applications,
          path: path ?? this.path,
          privateInstitution: privateInstitution ?? this.privateInstitution,
          parentsPay: parentsPay ?? this.parentsPay,
          scholarship: scholarship ?? this.scholarship,
          ptptn: ptptn ?? this.ptptn,
          monthsStudied: monthsStudied ?? this.monthsStudied,
          debt: debt ?? this.debt,
          birthdayMonths: birthdayMonths ?? this.birthdayMonths,
          terms: clearTerms ? null : terms ?? this.terms);

  Map<String, dynamic> toJson() => {
        'credential': credential?.name,
        'workStudy': workStudy,
        'paused': paused,
        'epfBalance': epfBalance,
        'epfApproved': epfApproved,
        'employer': employer.name,
        'refundDue': refundDue,
        'applications': applications,
        'path': path.name,
        'private': privateInstitution,
        'parents': parentsPay,
        'scholarship': scholarship,
        'ptptn': ptptn,
        'months': monthsStudied,
        'debt': debt,
        'birthdayMonths': birthdayMonths,
        if (terms case final enrolled?) 'terms': enrolled.toJson(),
      };

  factory Education.fromJson(Map<String, dynamic> data) => Education(
      credential: data['credential'] != null
          ? LifePath.values.byName(data['credential'] as String)
          : ['working', 'graduated'].contains(data['path'])
              ? switch (data['months']) {
                  24 => LifePath.diploma,
                  36 => LifePath.degree,
                  _ => null
                }
              : null,
      workStudy: data['workStudy'] as bool? ?? false,
      paused: data['paused'] as bool? ?? false,
      epfBalance: (data['epfBalance'] as num? ?? 0).toDouble(),
      epfApproved: data['epfApproved'] as bool? ?? false,
      employer:
          EmployerAid.values.byName(data['employer'] as String? ?? 'none'),
      refundDue: (data['refundDue'] as num? ?? 0).toDouble(),
      applications: (data['applications'] as List? ?? []).cast<String>(),
      path: LifePath.values.byName(data['path'] as String? ?? 'working'),
      privateInstitution: data['private'] as bool? ?? false,
      parentsPay: data['parents'] as bool? ?? false,
      scholarship: data['scholarship'] as bool? ?? false,
      ptptn: data['ptptn'] as bool? ?? false,
      monthsStudied: data['months'] as int? ?? 0,
      debt: (data['debt'] as num? ?? 0).toDouble(),
      birthdayMonths: data['birthdayMonths'] as int? ?? 0,
      terms: EducationTerms.fromJson(data['terms']));
}
