part of 'models.dart';

/// Illustrative return fares per traveller, before the month's transport CPI.
enum FlightRoute {
  langkawi('Langkawi', 'LGK', 240, 680, 1250),
  kotaKinabalu('Kota Kinabalu', 'BKI', 420, 1050, 1880),
  tokyo('Tokyo', 'HND', 1650, 4650, 8900);

  const FlightRoute(
      this.destination, this.code, this.economy, this.business, this.first);
  final String destination, code;
  final double economy, business, first;

  double fare(Cabin cabin) => switch (cabin) {
        Cabin.economy => economy,
        Cabin.business => business,
        Cabin.first => first
      };
}

enum Cabin {
  economy('Economy', 3, -2),
  business('Business', 4, -2),
  first('First Class', 4, -3);

  const Cabin(this.label, this.joy, this.stress);
  final String label;
  final int joy, stress;
}

/// Only the paid purchase line is saved. Reopening a save or refunding a
/// traveller never recalculates the original charge from the current fare.
class ReturnFlight {
  const ReturnFlight(this.route, this.cabin);
  final FlightRoute route;
  final Cabin cabin;

  String get id => 'flight_${route.code}_${cabin.name}';
  static final _flights = {
    for (final route in FlightRoute.values)
      for (final cabin in Cabin.values)
        ReturnFlight(route, cabin).id: ReturnFlight(route, cabin)
  };
  static ReturnFlight? lookup(String id) => _flights[id];

  ShopItem get ticket => ShopItem(
      id: id,
      name: 'KUL – ${route.code} · ${cabin.label}',
      type: ProductType.service,
      price: route.fare(cabin),
      cpiDivision: '07',
      description: '',
      icon: '');

  double price(PlayerState p, int travellers) =>
      money(p.cpiPrice(ticket.price, ticket.cpiDivision) * travellers);
  WellbeingDelta get benefit =>
      (health: 0, stress: cabin.stress, joy: cabin.joy);
  WellbeingDelta additionalEffect(PlayerState p) {
    if (p.bookedTrip != null) return noChange;
    final before = p.shopEffect;
    final after = shoppingBenefits([...p.keptItems, id]);
    return (
      health: 0,
      stress: after.stress - before.stress,
      joy: after.joy - before.joy
    );
  }
}

extension TravelPurchases on PlayerState {
  PurchaseLine? get bookedTrip => purchases
      .where((line) =>
          line.quantity > 0 && ReturnFlight.lookup(line.itemId) != null)
      .firstOrNull;
}
