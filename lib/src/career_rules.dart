part of 'models.dart';

extension FieldCareer on StudyField {
  CareerPath get relatedCareer => switch (this) {
        StudyField.business => CareerPath.business,
        StudyField.arts => CareerPath.service,
        _ => CareerPath.technical,
      };
}

extension PromotionSchedule on CareerLevel {
  int get promotionMonths => switch (this) {
        CareerLevel.entry => 12,
        CareerLevel.experienced => 18,
        CareerLevel.advanced => 24,
        CareerLevel.lead => 36,
        CareerLevel.executive => 0,
      };
}

/// All previews and decisions use the same completed credential and work history.
extension CareerRules on PlayerState {
  bool matchesField(CareerPath path) =>
      education.credential?.hasField == true &&
      education.credentialField?.relatedCareer == path;
  bool _lead(CareerPath path) =>
      education.credential == LifePath.masters &&
      matchesField(path) &&
      progressFor(path).completedJobs >= 36;

  CareerLevel levelFor(CareerPath path) {
    final floor = switch (education.credential) {
      LifePath.degree => CareerLevel.experienced,
      LifePath.masters => _lead(path) ? CareerLevel.lead : CareerLevel.advanced,
      _ => CareerLevel.entry,
    };
    return floor.index > careerLevel.index ? floor : careerLevel;
  }

  int qualificationBonus(CareerPath path) => switch (education.credential) {
        LifePath.foundation || LifePath.aLevels => 5,
        LifePath.diploma => 10,
        LifePath.degree => 15,
        LifePath.masters => _lead(path) ? 25 : 20,
        _ => 0,
      };
  int fieldBonus(CareerPath path) => matchesField(path) ? 10 : 0;
  int interviewChance(CareerPath path, int correct) =>
      (employment.chanceWithCorrectAnswers(correct) +
              qualificationBonus(path) +
              fieldBonus(path))
          .clamp(0, 100);
  bool isCurrentRole(CareerPath path) =>
      salaried && careerPath == path && levelFor(path) == careerLevel;
  String roleFor(CareerPath path) => Employment.roleKey(path, levelFor(path));
}
