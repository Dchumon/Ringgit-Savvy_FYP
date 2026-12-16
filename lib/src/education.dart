import 'dart:math' as math;

enum LifePath {
  working,
  deciding,
  diploma,
  degree,
  masters,
  graduated,
  foundation,
  aLevels
}

extension StudyRoute on LifePath {
  int get rank => switch (this) {
        LifePath.foundation || LifePath.aLevels => 1,
        LifePath.diploma => 2,
        LifePath.degree => 3,
        LifePath.masters => 4,
        _ => 0,
      };
  bool get preUniversity =>
      this == LifePath.foundation || this == LifePath.aLevels;
  bool get programme =>
      preUniversity ||
      this == LifePath.diploma ||
      this == LifePath.degree ||
      this == LifePath.masters;
  bool get hasField => programme && !preUniversity;
  bool get privateOnly => this == LifePath.aLevels;
  bool allowsLoan(bool isPrivate, {required bool workStudy}) => switch (this) {
        LifePath.foundation => isPrivate && !workStudy,
        LifePath.masters => !isPrivate,
        LifePath.diploma || LifePath.degree => true,
        _ => false,
      };
}

enum EmployerAid { none, sponsorship, reimbursement }

/// Illustrative programme totals in RM (public, private). Only the saved
/// enrolment terms are charged after a player accepts a programme.
enum StudyField {
  business('Business & Finance', (1200, 20000), (9540, 38400), (10660, 21000)),
  computing(
      'Information Technology', (1800, 23000), (10760, 45000), (12000, 26000)),
  science('Science', (2100, 24500), (10800, 48000), (13200, 28000)),
  engineering('Engineering', (2400, 28000), (11200, 60000), (15000, 32000)),
  arts('Arts & Communication', (1500, 18500), (8800, 32000), (9900, 19500));

  const StudyField(this.label, this.diploma, this.degree, this.masters);
  final String label;
  final (int, int) diploma, degree, masters;
  bool get scienceBand =>
      this == computing || this == science || this == engineering;
}

class EducationTerms {
  const EducationTerms(this.totalCents, this.months);
  final int totalCents;
  final int months;
  double get total => totalCents / 100;

  static EducationTerms? forRoute(LifePath course, bool privateInstitution,
      {StudyField field = StudyField.business, Education? previous}) {
    if (course == LifePath.foundation) {
      return EducationTerms(privateInstitution ? 650000 : 240000, 12);
    }
    if (course == LifePath.aLevels) {
      return privateInstitution ? const EducationTerms(1890000, 18) : null;
    }
    final fees = switch (course) {
      LifePath.diploma => field.diploma,
      LifePath.degree => field.degree,
      LifePath.masters => field.masters,
      _ => null,
    };
    if (fees == null) return null;
    final cents = (privateInstitution ? fees.$2 : fees.$1) * 100;
    final months = switch (course) {
      LifePath.diploma => privateInstitution ? 24 : 36,
      LifePath.masters => privateInstitution ? 24 : 18,
      _ => 36,
    };
    if (course == LifePath.degree &&
        previous?.credential == LifePath.diploma &&
        previous?.credentialField == field) {
      return EducationTerms((cents * 24 / 36).round(), 24);
    }
    return EducationTerms(cents, months);
  }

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
  static const double studentAllowance = 900;
  const Education({
    this.workStudy = false,
    this.paused = false,
    this.credential,
    this.field,
    this.credentialField,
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
  final StudyField? field, credentialField;

  Education withCompletedCourse(Education course) {
    if (course.path.rank < (credential?.rank ?? 0)) return this;
    return copyWith(credential: course.path, credentialField: course.field);
  }

  bool get canPursueDegree => credential?.programme == true;
  bool get canContinue =>
      credential?.preUniversity == true || credential == LifePath.diploma;
  bool canEnrol(LifePath course, {required bool alongsideWork}) {
    if (!course.programme) return false;
    if (course.preUniversity) return credential == null;
    if (course == LifePath.masters) return alongsideWork && canPursueMasters;
    if (course == LifePath.degree) {
      return canPursueDegree && (alongsideWork || canContinue);
    }
    return alongsideWork || credential == null || credential!.preUniversity;
  }

  bool get hasTransfer => path == LifePath.degree && terms?.months == 24;
  final EmployerAid employer;
  final double epfBalance, refundDue;
  final LifePath path;
  final bool privateInstitution, parentsPay, scholarship, ptptn;
  final int monthsStudied, birthdayMonths;
  final double debt;
  final List<String> applications;
  final EducationTerms? terms;

  bool get studying => !paused && path.programme;
  bool get fullTimeStudent => studying && !workStudy;
  static String programmeName(LifePath course) => switch (course) {
        LifePath.foundation => 'Foundation',
        LifePath.aLevels => 'A-Levels',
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

  double get monthlyLoanLimit {
    if (!path.allowsLoan(privateInstitution, workStudy: workStudy)) return 0;
    // A missing field identifies a legacy enrolment, including its old caps.
    final annualCap = switch (path) {
      LifePath.foundation => 6800,
      LifePath.diploma when !privateInstitution => 4750,
      LifePath.diploma => workStudy && field != null ? 5050 : 6800,
      LifePath.masters => 9500,
      LifePath.degree when workStudy => privateInstitution ? 5470 : 6180,
      LifePath.degree when field?.scienceBand == true =>
        privateInstitution ? 14030 : 6650,
      _ => privateInstitution ? 13600 : 6180,
    };
    return (annualCap * 100 ~/ 12) / 100;
  }

  double borrowing(int age) {
    if (!studying || !ptptn) return 0;
    return math.min(uncovered(age), monthlyLoanLimit);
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
          StudyField? field,
          StudyField? credentialField,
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
          field: clearTerms || !(path ?? this.path).hasField
              ? null
              : field ?? this.field,
          credentialField: credentialField ?? this.credentialField,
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
        if (field != null) 'field': field!.name,
        if (credentialField != null) 'credentialField': credentialField!.name,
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
      field:
          StudyField.values.where((v) => v.name == data['field']).firstOrNull,
      credentialField: StudyField.values
          .where((v) => v.name == data['credentialField'])
          .firstOrNull,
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
