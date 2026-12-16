part of 'models.dart';

const townProducts = <ShopItem>[
  ShopItem(
      id: 'instant_noodles',
      name: 'Instant noodles',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 5,
      description: 'Five quick portions for a tight week.',
      icon: ''),
  ShopItem(
      id: 'premium_rice',
      name: 'Premium fragrant rice',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 42,
      description:
          'Aromatic grains. Covers the same grocery needs as the other 5 kg bags.',
      icon: ''),
  ShopItem(
      id: 'frozen_meal',
      name: 'Frozen chicken rice',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 14,
      description: 'A ready meal for a busy evening.',
      icon: ''),
  ShopItem(
      id: 'fresh_fruit',
      name: 'Local fruit basket',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 18,
      description: 'Bananas, mangoes and apples to share.',
      icon: ''),
  ShopItem(
      id: 'tofu',
      name: 'Fresh tofu',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 4,
      description: 'An affordable centrepiece for a home-cooked meal.',
      icon: ''),
  ShopItem(
      id: 'rolled_oats',
      name: 'Rolled oats',
      type: ProductType.groceries,
      cpiDivision: '01',
      price: 12,
      description: 'Prepare several breakfasts at home.',
      icon: ''),
  ShopItem(
      id: 'laptop_repair',
      name: 'Laptop repair',
      type: ProductType.service,
      cpiDivision: '08',
      price: 180,
      description: 'Fix the faulty charging port and keep your laptop.',
      icon: ''),
  ShopItem(
      id: 'shoe_repair',
      name: 'Shoe repair',
      type: ProductType.service,
      cpiDivision: '03',
      price: 15,
      description: 'Mend a worn pair instead of buying new shoes.',
      icon: ''),
  ShopItem(
      id: 'used_laptop',
      name: 'Used laptop',
      type: ProductType.tech,
      cpiDivision: '08',
      price: 650,
      description: 'A tested second-hand laptop for study or work.',
      icon: ''),
  ShopItem(
      id: 'used_backpack',
      name: 'Used backpack',
      type: ProductType.fashion,
      cpiDivision: '03',
      price: 22,
      description: 'A sturdy patched bag. Counts towards school supplies.',
      icon: ''),
  ShopItem(
      id: 'karaoke',
      name: 'Karaoke session',
      type: ProductType.entertainment,
      cpiDivision: '09',
      price: 24,
      description: 'A one-hour singalong with friends.',
      icon: ''),
  ShopItem(
      id: 'roller_skating',
      name: 'Roller skating',
      type: ProductType.entertainment,
      cpiDivision: '09',
      price: 32,
      description: 'An active hour at the rink, including skate hire.',
      icon: ''),
];

const _packSizes = {
  'instant_noodles': '5 × 80 g',
  'premium_rice': '5 kg',
  'frozen_meal': '350 g',
  'fresh_fruit': '1 kg',
  'tofu': '300 g',
  'rolled_oats': '500 g',
  'karaoke': '1 h',
  'roller_skating': '1 h',
  'rice': '5 kg',
  'value_rice': '5 kg',
  'chicken': '1 kg',
  'milk': '1 L',
  'cooking_oil': '2 kg',
};

const noChange = (health: 0, stress: 0, joy: 0);

extension ProductBenefits on ShopItem {
  String? get packSize => _packSizes[id];
  WellbeingDelta get benefit => productBenefit(id);
}

WellbeingDelta productBenefit(String id) => ReturnFlight.lookup(id)?.benefit ?? switch (id) {
      'vegetables' || 'rolled_oats' => (health: 2, stress: 0, joy: 0),
      'chicken' || 'tofu' || 'eggs' => (health: 1, stress: 0, joy: 0),
      'fresh_fruit' => (health: 1, stress: 0, joy: 1),
      'premium_rice' || 'used_backpack' || 'pre_loved_denim_jacket' => (
          health: 0,
          stress: 0,
          joy: 1
        ),
      'instant_noodles' || 'shoe_repair' => (health: 0, stress: -1, joy: 0),
      'frozen_meal' || 'laptop_repair' || 'phone_repair' || 'repair' => (
          health: 0,
          stress: -2,
          joy: 0
        ),
      'used_laptop' => (health: 0, stress: -2, joy: 1),
      'cinema_ticket' || 'karaoke' || 'concert_ticket' => (
          health: 0,
          stress: -2,
          joy: 3
        ),
      'roller_skating' || 'bowling_session' || 'fitness_class' => (
          health: 1,
          stress: -1,
          joy: 2
        ),
      'museum_entry' => (health: 0, stress: -1, joy: 1),
      _ => switch (Restaurant.forId(id)) {
        Restaurant.warung => (health: 1, stress: -1, joy: 1),
        Restaurant.express => (health: -1, stress: -1, joy: 2),
        Restaurant.seri => (health: 0, stress: -2, joy: 3),
        null => noChange,
      },
    };

// Derive bonuses from retained purchases, so refunds and reloads cannot
// duplicate a benefit. Cap each meter independently across the whole month.
WellbeingDelta shoppingBenefits(Iterable<String> ids) {
  int health = 0, stress = 0, joy = 0;
  final visited = <Restaurant>{};
  for (final id in ids.toSet()) {
    final venue = Restaurant.forId(id);
    if (venue != null && !visited.add(venue)) continue;
    final d = productBenefit(id);
    health += d.health;
    stress += d.stress;
    joy += d.joy;
  }
  return (
    health: health.clamp(-1, 4),
    stress: stress.clamp(-4, 0),
    joy: joy.clamp(0, 4)
  );
}

enum FollowUp {
  none(''),
  repaired('Back to work with your repaired laptop.', stress: -2),
  secondHand('Your used laptop needs a battery service.', cost: 60),
  warranty('Your new laptop comes with setup support.', stress: -3, joy: 2),
  postponed(
      'Laptop callout due. Repair or buy used in the Shop to avoid the fee and disruption.',
      cost: 240,
      stress: 4,
      joy: -2),
  studyDelay(
      'Limited computer access disrupts study. Repair or buy used in the Shop to avoid the callout and catch-up work.',
      cost: 240,
      stress: 6,
      joy: -2),
  settled('You sorted out the laptop in the Shop. No callout fee.'),
  fridgeFixed('A working fridge makes meal planning easier.', stress: -2),
  fridgeWait('Collecting the stored groceries takes an extra trip.',
      cost: 18, stress: 1);

  const FollowUp(this.message, {this.cost = 0, this.stress = 0, this.joy = 0});
  final String message;
  final double cost;
  final int stress, joy;
  bool get canResolveInShop => this == postponed || this == studyDelay;
  WellbeingDelta get effect => (health: 0, stress: stress, joy: joy);
}

extension MonthlyEffects on PlayerState {
  Iterable<String> get keptItems =>
      purchases.where((p) => p.quantity > 0).map((p) => p.itemId);
  WellbeingDelta get shopEffect => shoppingBenefits(keptItems);
  FollowUp followUpWith(Iterable<String> extras) =>
      pendingEffect.canResolveInShop &&
              keptItems.followedBy(extras).any(isLaptopSolution)
          ? FollowUp.settled
          : pendingEffect;
  FollowUp get dueEffect => followUpWith(const []);
}

bool isLaptopSolution(String id) =>
    id == 'used_laptop' || id == 'laptop_repair';
