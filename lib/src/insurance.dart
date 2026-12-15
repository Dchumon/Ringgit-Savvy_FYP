part of 'models.dart';

/// Fictional household add-ons, not quotes for real insurance policies.
enum Cover {
  medical(30, 80, 500),
  vehicle(25, 60, 750);

  const Cover(this.monthly, this.percent, this.limit);
  final double monthly, limit;
  final int percent;

  bool available(PlayerState p) =>
      !p.isMinor &&
      (this == medical || p.assets.any((a) => a.type == ProductType.car));

  double benefit(double bill) {
    if (bill <= 0) return 0;
    final cents = (bill * 100).round();
    return ((cents * percent + 50) ~/ 100 / 100).clamp(0.0, limit).toDouble();
  }
}

extension HouseholdCover on PlayerState {
  Set<Cover> get activeCover => {
        for (final policy in insurance)
          if (policy.available(this)) policy,
      };

  double get premiums =>
      activeCover.fold(0.0, (sum, policy) => sum + policy.monthly);

  PlayerState withCover(Set<Cover> selected) => copyWith(
        insurance: Set.unmodifiable(
            selected.where((policy) => policy.available(this))),
      );

  /// Both the scenario preview and settlement use the same resolved choice.
  LifeEvent settleEvent(LifeEvent event) {
    final policy = event.risk;
    if (policy == null ||
        event.covered > 0 ||
        !activeCover.contains(policy) ||
        event.cost <= 0 ||
        event.choices.isNotEmpty) {
      return event;
    }
    final paid = policy.benefit(event.cost);
    return LifeEvent(event.title, event.description,
        ((event.cost * 100).round() - (paid * 100).round()) / 100, event.icon,
        risk: policy,
        covered: paid,
        followUp: event.followUp,
        wellbeing: event.wellbeing);
  }
}
