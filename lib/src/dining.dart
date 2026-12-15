part of 'models.dart';

const diningMenu = <ShopItem>[
  ShopItem(
      id: 'roti_canai',
      name: 'Roti Canai',
      price: 3,
      type: ProductType.food,
      description: 'Flaky flatbread with a bowl of dhal.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'mee_goreng',
      name: 'Mee Goreng',
      price: 7,
      type: ProductType.food,
      description: 'Wok-fried noodles with a sunny-side-up egg.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'teh_tarik',
      name: 'Teh Tarik',
      price: 3,
      type: ProductType.food,
      description: 'Freshly pulled milk tea with a frothy top.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'chicken_combo',
      name: 'Fried Chicken Combo',
      price: 19,
      type: ProductType.food,
      description: 'Crispy fried chicken, fries and a drink.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'chicken_burger',
      name: 'Chicken Burger',
      price: 12,
      type: ProductType.food,
      description: 'Crispy chicken, tomato and lettuce in a toasted bun.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'chicken_wrap',
      name: 'Grilled Chicken Wrap',
      price: 14,
      type: ProductType.food,
      description: 'Grilled chicken and crunchy vegetables in a tortilla.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'fries',
      name: 'French Fries',
      price: 6,
      type: ProductType.food,
      description: 'A small carton of golden fries.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'soda',
      name: 'Soft Drink',
      price: 4,
      type: ProductType.food,
      description: 'A chilled fizzy drink with ice.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'family_bucket',
      name: 'Family Chicken Bucket',
      price: 45,
      type: ProductType.food,
      description: 'A bucket of fried chicken to share.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'chicken_chop',
      name: 'Chicken Chop',
      price: 22,
      type: ProductType.food,
      description: 'Grilled chicken with black pepper sauce and salad.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'fish_chips',
      name: 'Fish and Chips',
      price: 25,
      type: ProductType.food,
      description: 'Battered fish, fries and a lemon wedge.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'nasi_kerabu',
      name: 'Nasi Kerabu',
      price: 18,
      type: ProductType.food,
      description: 'Butterfly pea rice with chicken, herbs and crackers.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'grilled_salmon',
      name: 'Grilled Salmon',
      price: 52,
      type: ProductType.food,
      description: 'Grilled salmon with broccoli and roasted vegetables.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'mushroom_pasta',
      name: 'Mushroom Carbonara',
      price: 24,
      type: ProductType.food,
      description: 'Spaghetti tossed in creamy mushroom sauce.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'lava_cake',
      name: 'Chocolate Lava Cake',
      price: 16,
      type: ProductType.food,
      description: 'Warm chocolate cake with a melting centre.',
      cpiDivision: '11',
      icon: ''),
  ShopItem(
      id: 'lemon_tea',
      name: 'Iced Lemon Tea',
      price: 8,
      type: ProductType.food,
      description: 'Black tea over ice with fresh lemon slices.',
      cpiDivision: '11',
      icon: ''),
];

enum Restaurant {
  warung('Warung Sudut Kita', 0, 0),
  express('Ayam Express', 0, 6),
  seri('Dapur Seri', 10, 6);

  const Restaurant(this.title, this.serviceRate, this.taxRate);
  final String title;
  final int serviceRate, taxRate;

  static Restaurant? forId(String id) => switch (id) {
        'nasi_lemak' ||
        'chicken_rice' ||
        'sandwiches' ||
        'kuih' ||
        'fruit_cup' ||
        'bubble_tea' ||
        'roti_canai' ||
        'mee_goreng' ||
        'teh_tarik' =>
          warung,
        'chicken_combo' ||
        'chicken_burger' ||
        'chicken_wrap' ||
        'fries' ||
        'soda' ||
        'family_bucket' =>
          express,
        'chicken_chop' ||
        'fish_chips' ||
        'nasi_kerabu' ||
        'grilled_salmon' ||
        'mushroom_pasta' ||
        'lava_cake' ||
        'lemon_tea' ||
        'casual_dining_set' ||
        'specialty_coffee' ||
        'viral_dessert_cup' =>
          seri,
        _ => null,
      };
}

/// Both percentages apply independently to the CPI-adjusted menu price.
/// Round each fee once per unit so quantity changes and refunds reconcile.
class MealPrice {
  MealPrice(this.venue, double price) : menuSen = (price * 100).round();
  final Restaurant venue;
  final int menuSen;
  int get serviceSen => (menuSen * venue.serviceRate + 50) ~/ 100;
  int get taxSen => (menuSen * venue.taxRate + 50) ~/ 100;
  int get totalSen => menuSen + serviceSen + taxSen;
}

extension DiningSpending on PlayerState {
  double get diningCharges =>
      purchases.fold<int>(0, (total, line) {
        final base = line.menuPrice;
        if (base == null) return total;
        return total + ((line.unitPaid - base) * 100).round() * line.quantity;
      }) /
      100;
}

extension CheckoutPrice on ShopItem {
  Restaurant? get restaurant =>
      type == ProductType.food ? Restaurant.forId(id) : null;
  MealPrice? get mealPrice =>
      restaurant == null ? null : MealPrice(restaurant!, price);
  double get checkoutPrice =>
      mealPrice == null ? price : mealPrice!.totalSen / 100;
}
