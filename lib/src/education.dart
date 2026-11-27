import 'dart:math' as math;

enum LifePath { working, deciding, diploma, degree, graduated }

class Education {
  const Education({
    this.path = LifePath.working,
    this.privateInstitution = false,
    this.parentsPay = false,
    this.scholarship = false,
    this.ptptn = false,
    this.applications = const [],
    this.monthsStudied = 0,
    this.debt = 0,
    this.birthdayMonths = 0,
  });

  final LifePath path;
  final bool privateInstitution, parentsPay, scholarship, ptptn;
  final int monthsStudied, birthdayMonths;
  final double debt;
  final List<String> applications;

  bool get studying => path == LifePath.diploma || path == LifePath.degree;
  bool get needsChoice =>
      path == LifePath.deciding || path == LifePath.graduated;
  int get duration => path == LifePath.diploma ? 24 : 36;

  String stage(int age) {
    if (age < 7) return 'Kindergarten';
    if (age < 13) return 'Primary school';
    if (age < 18) return 'Secondary school';
    return path == LifePath.diploma ? 'College diploma' : 'University degree';
  }

  double monthlyFee(int age) {
    if (age < 18) {
      if (!privateInstitution) return 0;
      if (age < 7) return 500;
      if (age < 13) return 1000 + (age - 7) * 25;
      return 1500 + (age - 13) * 50;
    }
    if (!studying) return 0;
    if (path == LifePath.diploma) return privateInstitution ? 800 : 100;
    return privateInstitution ? 1100 : 250;
  }

  double award(int age) => studying && scholarship ? monthlyFee(age) / 2 : 0;
  double family(int age) =>
      age < 18 || parentsPay ? monthlyFee(age) - award(age) : 0;
  double borrowing(int age) {
    if (!studying || !ptptn) return 0;
    final annualCap = path == LifePath.diploma
        ? (privateInstitution ? 6800 : 4750)
        : (privateInstitution ? 13600 : 6180);
    return math.min(monthlyFee(age) - award(age) - family(age),
        (annualCap * 100 ~/ 12) / 100);
  }

  double payable(int age) =>
      monthlyFee(age) - award(age) - family(age) - borrowing(age);
  double get repayment => path == LifePath.working ? math.min(150, debt) : 0;

  Education copyWith(
          {LifePath? path,
          bool? privateInstitution,
          bool? parentsPay,
          bool? scholarship,
          bool? ptptn,
          int? monthsStudied,
          double? debt,
          int? birthdayMonths,
          List<String>? applications}) =>
      Education(
          applications: applications ?? this.applications,
          path: path ?? this.path,
          privateInstitution: privateInstitution ?? this.privateInstitution,
          parentsPay: parentsPay ?? this.parentsPay,
          scholarship: scholarship ?? this.scholarship,
          ptptn: ptptn ?? this.ptptn,
          monthsStudied: monthsStudied ?? this.monthsStudied,
          debt: debt ?? this.debt,
          birthdayMonths: birthdayMonths ?? this.birthdayMonths);

  Map<String, dynamic> toJson() => {
        'applications': applications,
        'path': path.name,
        'private': privateInstitution,
        'parents': parentsPay,
        'scholarship': scholarship,
        'ptptn': ptptn,
        'months': monthsStudied,
        'debt': debt,
        'birthdayMonths': birthdayMonths,
      };

  factory Education.fromJson(Map<String, dynamic> data) => Education(
      applications: (data['applications'] as List? ?? []).cast<String>(),
      path: LifePath.values.byName(data['path'] as String? ?? 'working'),
      privateInstitution: data['private'] as bool? ?? false,
      parentsPay: data['parents'] as bool? ?? false,
      scholarship: data['scholarship'] as bool? ?? false,
      ptptn: data['ptptn'] as bool? ?? false,
      monthsStudied: data['months'] as int? ?? 0,
      debt: (data['debt'] as num? ?? 0).toDouble(),
      birthdayMonths: data['birthdayMonths'] as int? ?? 0);
}
