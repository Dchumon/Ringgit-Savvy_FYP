import 'models.dart';

/// Presentation only. The saved scores and one-off month result are authoritative.
enum AvatarMood {
  steady,
  cheerful,
  worried,
  tired,
  low,
  disappointed,
  excited,
  proud,
  celebrating;

  static AvatarMood fromWellbeing(HouseholdWellbeing w) {
    // A critical score takes priority even when another meter is doing well.
    if (w.health == 0) return tired;
    if (w.stress == 100) return worried;
    if (w.joy == 0) return low;
    if (w.health <= 20) return tired;
    if (w.stress >= 80) return worried;
    if (w.joy <= 20) return low;
    if (w.joy >= 80 || (w.health >= 60 && w.joy >= 60 && w.stress <= 40)) {
      return cheerful;
    }
    return steady;
  }

  /// A recap reacts to the event. Home always returns to current wellbeing.
  static AvatarMood forRecap(MonthResult result, HouseholdWellbeing after) {
    if (result.employmentNotice == EmploymentNotice.dismissed) {
      return disappointed;
    }
    if (result.graduated) return proud;
    if (result.careerPromotion) return excited;
    if (result.employmentNotice == EmploymentNotice.warning) return worried;
    if (result.newMilestones.isNotEmpty) return celebrating;
    final mood = fromWellbeing(after);
    if (mood == tired || mood == worried || mood == low) return mood;
    return result.positive ? cheerful : worried;
  }
}
