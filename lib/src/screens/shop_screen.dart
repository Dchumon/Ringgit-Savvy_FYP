import '../localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;

import '../app.dart';
import '../models.dart';
import '../shopping_lessons.dart';
import '../widgets/common.dart';
import '../widgets/tutorial_pointer.dart';
import 'shopping_lesson_dialog.dart';
import 'shopping_plan.dart';
import 'airport_screen.dart';
import 'bank_screen.dart';
import '../widgets/shop_street.dart';
import '../widgets/shopping_impact.dart';
import '../widgets/shop_product.dart';
import '../widgets/utility_receipt.dart';

part 'shop_comparison.dart';

enum _ShopSort { featured, priceAscending, priceDescending, nameAscending }

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, required this.controller});
  final GameController controller;

  static List<ShopItem> catalogForAge(int age) {
    if (age >= 18) return ShopScreenState.catalog;
    const excludedIds = {
      'weekend_getaway', 'service', 'electricity_bill', 'water_bill',
      'cooking_gas', 'internet', 'childcare', 'repair', 'donation',
      'basket', 'bulk', 'grocery_delivery', 'specialty_coffee',
      'house_cleaning', 'petrol_top_up', 'parking_fee',
    };
    return [
      ...ShopScreenState.catalog.where((item) =>
          item.type != ProductType.home &&
          item.type != ProductType.car &&
          !excludedIds.contains(item.id)),
      const ShopItem(id: 'school_stationery', cpiDivision: '09', name: 'School Stationery Set', type: ProductType.entertainment, price: 18, description: 'Pens, pencils and notebooks for school.', icon: ''),
      const ShopItem(id: 'school_backpack', cpiDivision: '03', name: 'School Backpack', type: ProductType.fashion, price: 65, description: 'An everyday bag for books and school supplies.', icon: ''),
      const ShopItem(id: 'comic_book', cpiDivision: '09', name: 'Comic Book', type: ProductType.entertainment, price: 20, description: 'A new story to read in your free time.', icon: ''),
      const ShopItem(id: 'badminton_set', cpiDivision: '09', name: 'Badminton Set', type: ProductType.entertainment, price: 45, description: 'A racket and shuttlecocks for games with friends.', icon: ''),
      const ShopItem(id: 'snack_pack', cpiDivision: '01', name: 'School Snack Pack', type: ProductType.groceries, price: 10, description: 'Fruit, crackers and a drink for your school day.', icon: ''),
      const ShopItem(id: 'lunch_ingredients', cpiDivision: '01', name: 'Packed Lunch Ingredients', type: ProductType.groceries, price: 18, description: 'Bread, eggs and fruit to prepare lunch at home.', icon: ''),
      const ShopItem(id: 'mobile_data', cpiDivision: '08', name: 'Prepaid Mobile Data', type: ProductType.tech, price: 15, description: 'A prepaid data top-up for staying connected.', icon: ''),
    ];
  }

  @override
  ShopScreenState createState() => ShopScreenState();
}

class ShopScreenState extends State<ShopScreen> {
  final _categoryScrollController = ScrollController();
  final _search = TextEditingController();
  final _basket = <ShopItem, int>{};
  _ShopSort _sort = _ShopSort.featured;
  StreetShop? _shop;
  bool _browsing = false;
  Set<String>? _featuredIds;
  bool _comparing = false;
  ProductType? filter;

  void _reportStage(){
    TutorialTargets.shopping(context,_basket.isNotEmpty?ShopStage.basket:_browsing?ShopStage.items:ShopStage.street);
  }

  void _enter(StreetShop? shop, {Set<String>? ids, bool comparing = false}) => setState(() {
    _comparing = comparing;
    _shop = shop;
    _browsing = true;
    _featuredIds = ids;
    filter = shop?.types.length == 1 ? shop!.types.single : null;
    page = 0;
    _search.clear();
    _reportStage();
  });

  void _leave() => setState(() {
    _browsing = false;
    _shop = null;
    _featuredIds = null;
    _comparing = false;
    filter = null;
    _search.clear();
    page = 0;
    _reportStage();
  });
  // Catalogue eligibility is independent of balances, quests and basket counts.
  (bool, bool)? _catalogKey;
  late List<ShopItem> _catalog;
  late List<StreetShop> _shops;
  final _categories = <StreetShop?,List<ProductType>>{};
  Record? _shelfKey;
  final _prices = <ShopItem,ShopItem>{};
  Record? _priceKey;
  List<({ShopItem original, ShopItem priced, String name})> _shelf = [];
  ShopItem _price(ShopItem item) => _prices.putIfAbsent(item, () => widget.controller.pricedItem(item));

  int page = 0;
  static const pageSize = 9;

  @override
  void dispose() {
    _categoryScrollController.dispose();
    _search.dispose();
    super.dispose();
  }

  static const catalog = <ShopItem>[
    // Illustrative base prices for game budgeting; CPI adjustments apply at checkout.
    ShopItem(id: 'charging_cable', cpiDivision: '08', name: 'Charging Cable', type: ProductType.tech, price: 15, description: 'A USB charging cable for everyday devices.', icon: ''),
    ShopItem(id: 'wireless_mouse', cpiDivision: '08', name: 'Wireless Mouse', type: ProductType.tech, price: 45, description: 'A portable mouse for study and work.', icon: ''),
    ShopItem(id: 'earphones', cpiDivision: '08', name: 'Earphones', type: ProductType.tech, price: 35, description: 'Wired earphones for music and calls.', icon: ''),
    ShopItem(id: 'usb_drive', cpiDivision: '08', name: 'USB Drive', type: ProductType.tech, price: 25, description: 'Portable storage for school and work files.', icon: ''),
    ShopItem(id: 'laptop_stand', cpiDivision: '08', name: 'Laptop Stand', type: ProductType.tech, price: 59, description: 'A stand to raise your laptop screen.', icon: ''),
    ShopItem(id: 'school_shoes', cpiDivision: '03', name: 'School Shoes', type: ProductType.fashion, price: 49, description: 'A pair of everyday school shoes.', icon: ''),
    ShopItem(id: 'sportswear', cpiDivision: '03', name: 'Sportswear', type: ProductType.fashion, price: 65, description: 'A comfortable outfit for exercise.', icon: ''),
    ShopItem(id: 'raincoat', cpiDivision: '03', name: 'Raincoat', type: ProductType.fashion, price: 30, description: 'A lightweight coat for rainy days.', icon: ''),
    ShopItem(id: 'socks', cpiDivision: '03', name: 'Socks', type: ProductType.fashion, price: 12, description: 'A pack of three pairs of everyday socks.', icon: ''),
    ShopItem(id: 'everyday_trousers', cpiDivision: '03', name: 'Everyday Trousers', type: ProductType.fashion, price: 55, description: 'Comfortable trousers for daily wear.', icon: ''),
    ShopItem(id: 'sunscreen', cpiDivision: '13', name: 'Sunscreen', type: ProductType.beauty, price: 28, description: 'A bottle of everyday sun protection.', icon: ''),
    ShopItem(id: 'face_wash', cpiDivision: '13', name: 'Face Wash', type: ProductType.beauty, price: 18, description: 'A gentle daily facial cleanser.', icon: ''),
    ShopItem(id: 'shampoo', cpiDivision: '13', name: 'Shampoo', type: ProductType.beauty, price: 16, description: 'A bottle of shampoo for regular hair care.', icon: ''),
    ShopItem(id: 'body_wash', cpiDivision: '13', name: 'Body Wash', type: ProductType.beauty, price: 14, description: 'A bottle of everyday body wash.', icon: ''),
    ShopItem(id: 'lip_balm', cpiDivision: '13', name: 'Lip Balm', type: ProductType.beauty, price: 10, description: 'A moisturizing balm for dry lips.', icon: ''),
    ShopItem(id: 'nasi_lemak', cpiDivision: '11', name: 'Nasi Lemak', type: ProductType.food, price: 5, description: 'Coconut rice with sambal and traditional sides.', icon: ''),
    ShopItem(id: 'chicken_rice', cpiDivision: '11', name: 'Chicken Rice', type: ProductType.food, price: 8, description: 'A serving of chicken with rice and soup.', icon: ''),
    ShopItem(id: 'sandwiches', cpiDivision: '11', name: 'Sandwiches', type: ProductType.food, price: 6, description: 'Freshly prepared sandwiches for a quick meal.', icon: ''),
    ShopItem(id: 'kuih', cpiDivision: '11', name: 'Kuih', type: ProductType.food, price: 4, description: 'A small selection of traditional kuih.', icon: ''),
    ShopItem(id: 'fruit_cup', cpiDivision: '11', name: 'Fruit Cup', type: ProductType.food, price: 5, description: 'A cup of freshly cut fruit.', icon: ''),
    ShopItem(id: 'cloud_storage', cpiDivision: '08', name: 'Cloud Storage', type: ProductType.subscription, price: 8, description: 'One month of extra online file storage.', icon: ''),
    ShopItem(id: 'learning_platform', cpiDivision: '09', name: 'Learning Platform', type: ProductType.subscription, price: 25, description: 'One month of access to online study materials.', icon: ''),
    ShopItem(id: 'language_learning', cpiDivision: '09', name: 'Language-learning Subscription', type: ProductType.subscription, price: 20, description: 'One month of language lessons and practice.', icon: ''),
    ShopItem(id: 'digital_newspaper', cpiDivision: '09', name: 'Digital Newspaper', type: ProductType.subscription, price: 15, description: 'One month of digital news access.', icon: ''),
    ShopItem(id: 'delivered_breakfast', cpiDivision: '11', name: 'Delivered Breakfast', type: ProductType.delivery, price: 12, description: 'A breakfast meal including delivery.', icon: ''),
    ShopItem(id: 'family_meal_bundle', cpiDivision: '11', name: 'Family Meal Bundle', type: ProductType.delivery, price: 65, description: 'A shared family meal including delivery.', icon: ''),
    ShopItem(id: 'vegetarian_lunch', cpiDivision: '11', name: 'Vegetarian Lunch', type: ProductType.delivery, price: 18, description: 'A meat-free lunch including delivery.', icon: ''),
    ShopItem(id: 'dinner_set', cpiDivision: '11', name: 'Dinner Set', type: ProductType.delivery, price: 25, description: 'A main dish and sides including delivery.', icon: ''),
    ShopItem(id: 'cinema_ticket', cpiDivision: '09', name: 'Cinema Ticket', type: ProductType.entertainment, price: 20, description: 'Admission to one movie screening.', icon: ''),
    ShopItem(id: 'bowling_session', cpiDivision: '09', name: 'Bowling Session', type: ProductType.entertainment, price: 18, description: 'One game of bowling with shoe rental.', icon: ''),
    ShopItem(id: 'museum_entry', cpiDivision: '09', name: 'Museum Entry', type: ProductType.entertainment, price: 10, description: 'Admission to a local museum.', icon: ''),
    ShopItem(id: 'board_game', cpiDivision: '09', name: 'Board Game', type: ProductType.entertainment, price: 55, description: 'A tabletop game to play with family or friends.', icon: ''),
    ShopItem(id: 'novel', cpiDivision: '09', name: 'Novel', type: ProductType.entertainment, price: 35, description: 'A paperback story for leisure reading.', icon: ''),
    ShopItem(id: 'haircut', cpiDivision: '13', name: 'Haircut', type: ProductType.service, price: 20, description: 'A basic haircut at a local salon.', icon: ''),
    ShopItem(id: 'laundry', cpiDivision: '03', name: 'Laundry', type: ProductType.service, price: 15, description: 'A wash-and-dry load of everyday clothes.', icon: ''),
    ShopItem(id: 'phone_repair', cpiDivision: '08', name: 'Phone Repair', type: ProductType.service, price: 120, description: 'A basic phone repair service.', icon: ''),
    ShopItem(id: 'house_cleaning', cpiDivision: '04', name: 'House Cleaning', type: ProductType.service, price: 90, description: 'A basic household cleaning session.', icon: ''),
    ShopItem(id: 'tuition_session', cpiDivision: '10', name: 'Tuition Session', type: ProductType.service, price: 40, description: 'One guided academic tuition session.', icon: ''),
    ShopItem(id: 'value_rice', cpiDivision: '01', name: 'Value rice', type: ProductType.groceries, price: 23, description: 'A budget 5 kg pack of rice for home cooking.', icon: ''),
    ShopItem(id: 'rice', cpiDivision: '01', name: 'Rice', type: ProductType.groceries, price: 28, description: 'A 5 kg bag of rice for home cooking.', icon: ''),
    ...townProducts,
    ...diningMenu,
    ShopItem(id: 'eggs', cpiDivision: '01', name: 'Eggs', type: ProductType.groceries, price: 8, description: 'A pack of ten eggs.', icon: ''),
    ShopItem(id: 'bread', cpiDivision: '01', name: 'Bread', type: ProductType.groceries, price: 4, description: 'A loaf of sliced bread.', icon: ''),
    ShopItem(id: 'milk', cpiDivision: '01', name: 'Milk', type: ProductType.groceries, price: 7, description: 'A 1 litre carton of milk.', icon: ''),
    ShopItem(id: 'vegetables', cpiDivision: '01', name: 'Vegetables', type: ProductType.groceries, price: 10, description: 'A selection of fresh vegetables.', icon: ''),
    ShopItem(id: 'chicken', cpiDivision: '01', name: 'Chicken', type: ProductType.groceries, price: 20, description: 'A 1 kg portion of fresh chicken.', icon: ''),
    ShopItem(id: 'cooking_oil', cpiDivision: '01', name: 'Cooking Oil', type: ProductType.groceries, price: 14, description: 'A 2 kg bottle of cooking oil.', icon: ''),
    ShopItem(id: 'bus_ticket', cpiDivision: '07', name: 'Bus Ticket', type: ProductType.transport, price: 3, description: 'A single local bus journey.', icon: ''),
    ShopItem(id: 'train_fare', cpiDivision: '07', name: 'Train Fare', type: ProductType.transport, price: 5, description: 'A single local train journey.', icon: ''),
    ShopItem(id: 'ride_hailing_trip', cpiDivision: '07', name: 'Ride-hailing Trip', type: ProductType.transport, price: 15, description: 'A short local ride-hailing journey.', icon: ''),
    ShopItem(id: 'petrol_top_up', cpiDivision: '07', name: 'Petrol Top-up', type: ProductType.transport, price: 30, description: 'A fuel top-up for everyday driving.', icon: ''),
    ShopItem(id: 'parking_fee', cpiDivision: '07', name: 'Parking Fee', type: ProductType.transport, price: 4, description: 'A short parking session.', icon: ''),
    ShopItem(id: 'first_aid_kit', cpiDivision: '06', name: 'First-aid Kit', type: ProductType.healthcare, price: 35, description: 'Basic dressings and supplies for minor injuries.', icon: ''),
    ShopItem(id: 'thermometer', cpiDivision: '06', name: 'Thermometer', type: ProductType.healthcare, price: 25, description: 'A digital thermometer for checking temperature.', icon: ''),
    ShopItem(id: 'eye_examination', cpiDivision: '06', name: 'Eye Examination', type: ProductType.healthcare, price: 50, description: 'A routine vision examination.', icon: ''),
    ShopItem(id: 'prescription_glasses', cpiDivision: '06', name: 'Prescription Glasses', type: ProductType.healthcare, price: 180, description: 'A basic frame and prescription lenses.', icon: ''),
    ShopItem(id: 'rental_room', cpiDivision: '04', name: 'Rental Room', type: ProductType.home, price: 0, monthlyPayment: 450, description: 'A monthly rental for independent living.', icon: 'condo', allowedPlans: [PaymentPlan.rent]),
    ShopItem(id: 'studio_apartment', cpiDivision: '04', name: 'Studio Apartment', type: ProductType.home, price: 0, monthlyPayment: 950, description: 'A monthly rental for independent living.', icon: 'condo', allowedPlans: [PaymentPlan.rent]),
    ShopItem(id: 'affordable_apartment', name: 'Affordable Apartment', type: ProductType.home, price: 150000, monthlyPayment: 950, description: 'A home with purchase and instalment options.', icon: 'flat_home', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'semi_detached_house', name: 'Semi-detached House', type: ProductType.home, price: 650000, monthlyPayment: 4100, description: 'A home with purchase and instalment options.', icon: 'terrace_home', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'used_compact_car', cpiDivision: '07', name: 'Used Compact Car', type: ProductType.car, price: 24000, monthlyPayment: 350, description: 'An everyday vehicle with purchase and instalment options.', icon: 'compact', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'used_sedan', cpiDivision: '07', name: 'Used Sedan', type: ProductType.car, price: 42000, monthlyPayment: 580, description: 'An everyday vehicle with purchase and instalment options.', icon: 'sedan', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'family_mpv', cpiDivision: '07', name: 'Family MPV', type: ProductType.car, price: 110000, monthlyPayment: 1350, description: 'An everyday vehicle with purchase and instalment options.', icon: 'sedan', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'hybrid_car', cpiDivision: '07', name: 'Hybrid Car', type: ProductType.car, price: 125000, monthlyPayment: 1500, description: 'An everyday vehicle with purchase and instalment options.', icon: 'ev', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'phone_case', cpiDivision: '08', name: 'Phone Case', type: ProductType.tech, price: 29, description: 'A protective case with a patterned finish.', icon: ''),
    ShopItem(id: 'custom_phone_accessory', cpiDivision: '08', name: 'Custom Phone Accessory', type: ProductType.tech, price: 15, description: 'A personalized accessory for your phone.', icon: ''),
    ShopItem(id: 'screen_cleaning_kit', cpiDivision: '08', name: 'Screen Cleaning Kit', type: ProductType.tech, price: 18, description: 'A cloth and cleaner for your devices.', icon: ''),
    ShopItem(id: 'portable_charger', cpiDivision: '08', name: 'Portable Charger', type: ProductType.tech, price: 79, description: 'Backup power for a day out.', icon: ''),
    ShopItem(id: 'streetwear_tee', cpiDivision: '03', name: 'Streetwear Tee', type: ProductType.fashion, price: 55, description: 'A relaxed graphic tee.', icon: ''),
    ShopItem(id: 'everyday_sneakers', cpiDivision: '03', name: 'Everyday Sneakers', type: ProductType.fashion, price: 145, description: 'Casual sneakers for daily wear.', icon: ''),
    ShopItem(id: 'pre_loved_denim_jacket', cpiDivision: '03', name: 'Pre-loved Denim Jacket', type: ProductType.fashion, price: 65, description: 'A secondhand wardrobe staple.', icon: ''),
    ShopItem(id: 'personalized_bracelet', cpiDivision: '13', name: 'Personalized Bracelet', type: ProductType.fashion, price: 39, description: 'A bracelet with a custom initial.', icon: ''),
    ShopItem(id: 'clean_beauty_balm', cpiDivision: '13', name: 'Clean Beauty Balm', type: ProductType.beauty, price: 32, description: 'A fragrance-free multipurpose balm.', icon: ''),
    ShopItem(id: 'teen_skincare_kit', cpiDivision: '13', name: 'Teen Skincare Kit', type: ProductType.beauty, price: 58, description: 'Gentle cleanser and moisturizer.', icon: ''),
    ShopItem(id: 'tinted_lip_gloss', cpiDivision: '13', name: 'Tinted Lip Gloss', type: ProductType.beauty, price: 25, description: 'A light everyday tint.', icon: ''),
    ShopItem(id: 'specialty_coffee', cpiDivision: '11', name: 'Specialty Coffee', type: ProductType.food, price: 15, description: 'A café-made single-origin coffee.', icon: ''),
    ShopItem(id: 'bubble_tea', cpiDivision: '11', name: 'Bubble Tea', type: ProductType.food, price: 12, description: 'Milk tea with chewy pearls.', icon: ''),
    ShopItem(id: 'viral_dessert_cup', cpiDivision: '11', name: 'Viral Dessert Cup', type: ProductType.food, price: 19, description: 'A layered chocolate and pistachio treat.', icon: ''),
    ShopItem(id: 'casual_dining_set', cpiDivision: '11', name: 'Casual Dining Set', type: ProductType.food, price: 28, description: 'A main dish and a drink.', icon: ''),
    ShopItem(id: 'music_streaming_pass', cpiDivision: '09', name: 'Music Streaming Pass', type: ProductType.subscription, price: 16, description: 'One month of music streaming.', icon: ''),
    ShopItem(id: 'video_streaming_pass', cpiDivision: '09', name: 'Video Streaming Pass', type: ProductType.subscription, price: 29, description: 'One month of video streaming.', icon: ''),
    ShopItem(id: 'digital_book_pass', cpiDivision: '09', name: 'Digital Book Pass', type: ProductType.subscription, price: 20, description: 'One month of access to a digital book library.', icon: ''),
    ShopItem(id: 'delivered_meal', cpiDivision: '11', name: 'Delivered Meal', type: ProductType.delivery, price: 24, description: 'A ready-to-eat meal including delivery.', icon: ''),
    ShopItem(id: 'grocery_delivery', cpiDivision: '01', name: 'Grocery Delivery', type: ProductType.delivery, price: 45, description: 'A small grocery order including delivery.', icon: ''),
    ShopItem(id: 'concert_ticket', cpiDivision: '09', name: 'Concert Ticket', type: ProductType.entertainment, price: 120, description: 'Admission to a live show.', icon: ''),
    ShopItem(id: 'gaming_pass', cpiDivision: '09', name: 'Gaming Pass', type: ProductType.entertainment, price: 30, description: 'Access to a collection of games for one month.', icon: ''),
    ShopItem(id: 'fitness_class', cpiDivision: '09', name: 'Fitness Class', type: ProductType.entertainment, price: 35, description: 'A single instructor-led class.', icon: ''),
    ShopItem(id: 'weekend_getaway', cpiDivision: '11', name: 'Weekend Getaway', type: ProductType.entertainment, price: 250, description: 'A short local trip package.', icon: ''),
    ShopItem(id: 'kampung_home', name: 'Rumah Kampung', type: ProductType.home, price: 95000, monthlyPayment: 720, description: 'A modest freehold home with room to grow.', icon: 'kampung', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'flat_home', name: 'Flat Bandar', type: ProductType.home, price: 180000, monthlyPayment: 1350, description: 'Compact city living near transit.', icon: 'flat', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'terrace_home', name: 'Rumah Teres', type: ProductType.home, price: 420000, monthlyPayment: 2900, description: 'A practical family terrace house.', icon: 'terrace', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'condo_rent', cpiDivision: '04', name: 'Condo Sewa', type: ProductType.home, price: 0, monthlyPayment: 1850, description: 'A rented condominium with shared facilities.', icon: 'condo', allowedPlans: [
      PaymentPlan.rent
    ]),
    ShopItem(id: 'bungalow', name: 'Banglo Mewah', type: ProductType.home, price: 1450000, monthlyPayment: 8800, description: 'A prestige home for a resilient household.', icon: 'bungalow', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'compact', cpiDivision: '07', name: 'Kereta Kompak', type: ProductType.car, price: 48000, monthlyPayment: 620, description: 'Fuel-efficient everyday transport.', icon: 'compact_car', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'sedan', cpiDivision: '07', name: 'Sedan Keluarga', type: ProductType.car, price: 92000, monthlyPayment: 1080, description: 'Comfort and boot space for the family.', icon: 'sedan', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'ev', cpiDivision: '07', name: 'EV Bandar', type: ProductType.car, price: 155000, monthlyPayment: 1720, description: 'Electric driving with lower routine fuel cost.', icon: 'ev', allowedPlans: [
      PaymentPlan.full,
      PaymentPlan.instalment
    ]),
    ShopItem(id: 'basket', cpiDivision: '01', name: 'Bakul Dapur', type: ProductType.groceries, price: 130, description: 'Rice, vegetables, protein and staples.', icon: 'basket'),
    ShopItem(id: 'bulk', cpiDivision: '01', name: 'Pantry Bulk Pack', type: ProductType.groceries, price: 290, description: 'Larger-value household pantry bundle.', icon: 'bulk'),
    ShopItem(id: 'pass', cpiDivision: '07', name: 'Transit Monthly Pass', type: ProductType.transport, price: 100, description: 'Predictable public-transport spending.', icon: 'pass'),
    ShopItem(id: 'service', cpiDivision: '07', name: 'Vehicle Service', type: ProductType.transport, price: 260, description: 'Preventive maintenance before a breakdown.', icon: 'service'),
    ShopItem(id: 'clinic', cpiDivision: '06', name: 'Clinic Visit', type: ProductType.healthcare, price: 85, description: 'Primary-care consultation and basic medicine.', icon: 'clinic'),
    ShopItem(id: 'dental', cpiDivision: '06', name: 'Dental Check-up', type: ProductType.healthcare, price: 160, description: 'Routine examination and cleaning.', icon: 'dental'),
    ShopItem(id: 'electricity_bill', cpiDivision: '04', name: 'Electricity Bill', type: ProductType.utilities, price: 100, description: 'One month of household electricity usage.', icon: ''),
    ShopItem(id: 'water_bill', cpiDivision: '04', name: 'Water Bill', type: ProductType.utilities, price: 30, description: 'One month of household water usage.', icon: ''),
    ShopItem(id: 'cooking_gas', cpiDivision: '04', name: 'Cooking Gas', type: ProductType.utilities, price: 20, description: 'A household cooking gas top-up for the month.', icon: ''),
    ShopItem(id: 'internet', cpiDivision: '08', name: 'Home Internet', type: ProductType.service, price: 129, description: 'One month of household connectivity.', icon: 'internet'),
    ShopItem(id: 'childcare', cpiDivision: '13', name: 'Childcare Day Pack', type: ProductType.service, price: 180, description: 'Flexible supervised childcare support.', icon: 'childcare'),
    ShopItem(id: 'repair', cpiDivision: '04', name: 'Home Repair Visit', type: ProductType.service, price: 220, description: 'Basic plumbing or electrical call-out.', icon: 'repair'),
    ShopItem(id: 'donation', name: 'Community Contribution', type: ProductType.service, price: 250, description: 'Support a verified local community programme.', icon: 'donation'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final player = controller.player!;
    final strings = appStrings(context);
    final eligibility = (player.isMinor, player.currentHome != null);
    if (_catalogKey != eligibility) {
      _catalogKey = eligibility;
      _categories.clear();
      _catalog = ShopScreen.catalogForAge(player.age)
          .where((item) => item.type != ProductType.utilities || eligibility.$2)
          .toList();
      _shops = StreetShop.values.where((shop) => shop == StreetShop.airport || shop == StreetShop.bank || _catalog.any(shop.stocks)).toList();
    }
    final ageCatalog = _catalog;
    final prices = (controller, eligibility, player.cpiFactors,
        player.utilityReceiptLines, player.currentHome?.catalogueId);
    if (_priceKey != prices) {
      _priceKey = prices;
      _prices.clear();
      _shelfKey = null;
    }
    final situation = ShoppingSituation.forMonth(player);
    final scale = MediaQuery.textScalerOf(context).scale(12) / 12;
    final essentialGaps = controller.engine.essentialGapsFor(player);
    final shops = _shops;
    final categories = _categories.putIfAbsent(_shop, () =>
        (_shop?.types ?? ProductType.values)
            .where((type) => ageCatalog.any((item) =>
                item.type == type && (_shop?.stocks(item) ?? true)))
            .toList());
    final comparison = player.quests.where((q) => q.paidOnCompletion).firstOrNull;
    if (_comparing && _featuredIds != comparison?.priceItems) {
      _featuredIds = comparison?.priceItems;
      filter = null;
      page = 0;
    }
    final lesson =
        player.quests.where((q) => q.id == ShoppingLesson.forPlayer(player).id).firstOrNull;
    final activeFilter = categories.contains(filter) ? filter : null;
    final guideShopping = TutorialTargets.pointsTo(context, TutorialTarget.shop);
    final query = _search.text.trim().toLowerCase();
    final shelfKey = (_shop, _featuredIds, activeFilter, query, _sort, strings.localeName);
    if (_browsing && _shelfKey != shelfKey) {
      _shelfKey = shelfKey;
      _shelf = [
        for (final item in ageCatalog)
          if ((_shop?.stocks(item) ?? true) && categories.contains(item.type) &&
              (_featuredIds?.contains(item.id) ?? true) &&
              (activeFilter == null || item.type == activeFilter) &&
              (query.isEmpty ||
                  [
                    item.name,
                    if (item.restaurant != null) item.restaurant!.title,
                    translate(context, item.name),
                    translate(context, item.description),
                    translate(context, item.type.label)
                  ].any((text) => text.toLowerCase().contains(query))))
            (
              original: item,
              priced: _price(item),
              name: translate(context, item.name).toLowerCase()
            ),
      ];
      if (_sort != _ShopSort.featured) {
        _shelf.sort((a, b) {
          final priceOrder = shelfPrice(a.priced).compareTo(shelfPrice(b.priced));
          final order = switch (_sort) {
            _ShopSort.priceAscending => priceOrder,
            _ShopSort.priceDescending => -priceOrder,
            _ => 0,
          };
          return order == 0 ? a.name.compareTo(b.name) : order;
        });
      }
    }
    final items = _shelf;
    final pageCount = (items.length + pageSize - 1) ~/ pageSize;
    if (page >= pageCount) page = pageCount > 0 ? pageCount - 1 : 0;
    final visibleItems = items.skip(page * pageSize).take(pageSize).toList();
    return Column(children: [
      Expanded(
          child: AnimatedSwitcher(
              duration: shopMotion(context, 280),
              transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                      position:
                          Tween(begin: const Offset(.04, 0), end: Offset.zero).animate(animation),
                      child: child)),
              child: !_browsing
                  ? ListView(
                      key: const ValueKey('town'),
                      padding: const EdgeInsets.only(bottom: 16),
                      children: [
                          if (player.dueEffect.canResolveInShop)
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                                EventReminder(player.dueEffect, strings.townLater),
                                TextButton.icon(onPressed: () => _enter(null, ids: {'laptop_repair','used_laptop'}),
                                  icon: const Icon(Icons.compare_arrows_rounded),
                                  label: Text(strings.townAlternative)),
                              ])),
                          ShopStreet(
                              shops: shops,
                              guide: guideShopping && _basket.isEmpty,
                              onEnter: (shop) {
                                if (shop == StreetShop.bank) {
                                  Navigator.push(context, MaterialPageRoute<void>(
                                    builder: (_) => BankScreen(controller: controller)));
                                } else if (shop == StreetShop.airport) {
                                  openAirport(context, controller);
                                } else {
                                  _enter(shop);
                                }
                              },
                              onSearch: () => _enter(null)),
                          Padding(
                              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                              child:
                                  Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                                LayoutBuilder(builder: (context, constraints) {
                                  final idea = _ideaCard(context, situation, essentialGaps);
                                  if (comparison == null) return idea;
                                  final quest = _questCard(context, comparison, () => _enter(
                                      null, ids: comparison.priceItems, comparing: true));
                                  return constraints.maxWidth >= 740
                                      ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                          Expanded(child: idea), Expanded(child: quest)])
                                      : Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [idea, quest]);
                                }),
                                if (lesson != null)
                                  TextButton.icon(
                                      onPressed: lesson.complete
                                          ? null
                                          : () =>
                                              showShoppingLesson(context, controller, ageCatalog),
                                      icon: const Icon(Icons.school_outlined),
                                      label: Text(strings.lessonOpen)),
                              ])),
                        ])
                  : CustomScrollView(
                      key: const ValueKey('shelves'),
                      scrollCacheExtent: guideShopping ? const ScrollCacheExtent.pixels(1200) : null,
                      slivers: [
                        SliverToBoxAdapter(
                            child: Padding(
                                padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
                                child: Row(children: [
                                  IconButton(
                                      onPressed: _leave,
                                      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                                      icon: const Icon(Icons.arrow_back)),
                                  if (_shop case final shop?)
                                    Padding(
                                        padding: const EdgeInsets.only(right: 10),
                                        child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.asset(shop.image,
                                                width: 64, height: 60, cacheWidth: 192, fit: BoxFit.cover))),
                                  Expanded(
                                      child: Text(_comparing && comparison != null
                                          ? translate(context, comparison.title)
                                          : _shop?.title ?? strings.shopSearchItems,
                                          style: Theme.of(context).textTheme.titleLarge)),
                                  if (_shop != null || _featuredIds != null)
                                    IconButton(
                                        onPressed: () => _enter(null),
                                        tooltip: strings.shopSearchItems,
                                        icon: const Icon(Icons.travel_explore)),
                                ]))),
                        SliverToBoxAdapter(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                                child: Text(pricingText(context, player.cpiMonth),
                                    style: Theme.of(context).textTheme.bodySmall))),
                        if (_shop == StreetShop.express || _shop == StreetShop.seri)
                          SliverToBoxAdapter(child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            child: Text(_shop == StreetShop.express ? strings.expressRates : strings.seriRates,
                              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: Theme.of(context).colorScheme.primary)))),
                        if (comparison != null &&
                            (_featuredIds == comparison.priceItems ||
                                (_shop != null && ageCatalog.any((item) =>
                                    comparison.priceItems.contains(item.id) && _shop!.stocks(item)))))
                          SliverToBoxAdapter(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: _questCard(context, comparison, () {
                                    final candidates = ageCatalog.where((item) =>
                                        comparison.priceItems.contains(item.id));
                                    final next = candidates
                                        .where((item) =>
                                            !player.viewedCatalogItems.contains('price:${item.id}'))
                                        .firstOrNull;
                                    if (next != null) _openItem(next);
                                  }, compact: true))),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: LayoutBuilder(builder: (context, constraints) {
                              final search = TextField(
                                controller: _search,
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  isDense: true,
                                  filled: true,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                                  hintText: strings.shopSearchItems,
                                  prefixIcon: const Icon(Icons.search_rounded),
                                  suffixIcon: _search.text.isEmpty
                                      ? null
                                      : IconButton(
                                          tooltip: strings.shopClearSearch,
                                          onPressed: () => setState(() {
                                            _search.clear();
                                            page = 0;
                                          }),
                                          icon: const Icon(Icons.close_rounded),
                                        ),
                                ),
                                onChanged: (_) => setState(() => page = 0),
                              );
                              String sortLabel(_ShopSort option) => switch (option) {
                                _ShopSort.featured => strings.shopSortFeatured,
                                _ShopSort.priceAscending => strings.shopSortPriceAscending,
                                _ShopSort.priceDescending => strings.shopSortPriceDescending,
                                _ShopSort.nameAscending => strings.shopSortNameAscending,
                              };
                              final sort = InputDecorator(
                                decoration: InputDecoration(
                                  labelText: strings.shopSortBy,
                                  isDense: true,
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<_ShopSort>(
                                    isExpanded: true,
                                    isDense: true,
                                    value: _sort,
                                    items: [
                                      for (final option in _ShopSort.values)
                                        DropdownMenuItem(
                                          value: option,
                                          child: Text(sortLabel(option), maxLines: 1, overflow: TextOverflow.ellipsis),
                                        ),
                                    ],
                                    onChanged: (value) {
                                      if (value == null) return;
                                      setState(() {
                                        _sort = value;
                                        page = 0;
                                      });
                                    },
                                  ),
                                ),
                              );
                              return constraints.maxWidth >= 560 * scale
                                  ? Row(children: [
                                      Expanded(child: search),
                                      const SizedBox(width: 12),
                                      SizedBox(width: 220, child: sort)
                                    ])
                                  : Row(children: [
                                      Expanded(child: search),
                                      const SizedBox(width: 6),
                                      PopupMenuButton<_ShopSort>(
                                        tooltip: strings.shopSortBy,
                                        icon: const Icon(Icons.sort_rounded),
                                        initialValue: _sort,
                                        onSelected: (value) => setState(() {
                                          _sort = value;
                                          page = 0;
                                        }),
                                        itemBuilder: (_) => [
                                          for (final option in _ShopSort.values)
                                            CheckedPopupMenuItem(value: option, checked: option == _sort,
                                              child: Text(sortLabel(option))),
                                        ],
                                      ),
                                    ]);
                            }),
                          ),
                        ),
                        if (!_comparing && categories.length > 1)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                              child: Scrollbar(
                                controller: _categoryScrollController,
                                thumbVisibility: true,
                                trackVisibility: true,
                                interactive: true,
                                scrollbarOrientation: ScrollbarOrientation.bottom,
                                child: SingleChildScrollView(
                                  controller: _categoryScrollController,
                                  // The tutorial hand extends beyond the chip's corner.
                                  padding: const EdgeInsetsDirectional.only(
                                    top: 8,
                                    end: 8,
                                    bottom: 14,
                                  ),
                                  scrollDirection: Axis.horizontal,
                                  child: Row(children: [
                                    ChoiceChip(
                                        label: const AppText('All'),
                                        selected: activeFilter == null,
                                        onSelected: (_) => setState(() {
                                              filter = null;
                                              page = 0;
                                            })),
                                    ...categories.map((type) => Padding(
                                          padding: const EdgeInsets.only(left: 8),
                                          child: TutorialPointer(
                                            active: guideShopping &&
                                                _basket.isEmpty &&
                                                activeFilter != ProductType.groceries &&
                                                type == ProductType.groceries,
                                            child: ChoiceChip(
                                                label: AppText(type.label),
                                                selected: activeFilter == type,
                                                onSelected: (_) => setState(() {
                                                      filter = type;
                                                      page = 0;
                                                    })),
                                          ),
                                        )),
                                  ]),
                                ),
                              ),
                            ),
                          ),
                        if (visibleItems.isEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(strings.shopNoMatchingItems, textAlign: TextAlign.center),
                            ),
                          ),
                        SliverPadding(
                          padding: const EdgeInsets.all(16),
                          sliver: SliverLayoutBuilder(builder: (context, constraints) {
                            final width = constraints.crossAxisExtent;
                            final columns = width < 270 * scale ? 1 : width < 520 * scale ? 2 : 3;
                            return SliverGrid.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              mainAxisExtent: (width / columns).clamp(130.0, 210.0) + 51 + 109 * scale,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            itemCount: visibleItems.length,
                            itemBuilder: (context, index) {
                              final entry = visibleItems[index];
                              final item = entry.priced;
                              final options = comparisonOptions(entry.original, ageCatalog, _price);
                              return TutorialPointer(
                                  active: guideShopping &&
                                      _basket.isEmpty &&
                                      activeFilter == ProductType.groceries &&
                                      index == 0,
                                  child: ShopProductCard(
                                    item: item,
                                    image: _itemImage(item),
                                    pack: _packLabel(context, item),
                                    count: _basket[entry.original] ?? 0,
                                    lowest: options.isNotEmpty &&
                                        shelfPrice(item) < shelfPrice(_price(options.first)),
                                    onOpen: () => _openItem(entry.original),
                                    onAdd: () => _addToBasket(entry.original, 1),
                                    onCompare: options.isEmpty ? null : () => _compare(entry.original, options),
                                  ));
                            },
                          );
                          }),
                        ),
                        if (pageCount > 1)
                          SliverToBoxAdapter(
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              IconButton(
                                tooltip: translate(context, 'Previous shop page'),
                                onPressed: page > 0 ? () => setState(() => page--) : null,
                                icon: const Icon(Icons.chevron_left),
                              ),
                              Flexible(
                                child: Text(
                                  appStrings(context).pageOf('${page + 1}', '$pageCount'),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              IconButton(
                                tooltip: translate(context, 'Next shop page'),
                                onPressed:
                                    page + 1 < pageCount ? () => setState(() => page++) : null,
                                icon: const Icon(Icons.chevron_right),
                              ),
                            ]),
                          ),
                      ],
                    ))),
      SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 6, 16, 8),
        child: SizedBox(
          width: double.infinity,
          child: TutorialPointer(
              active: guideShopping && _basket.isNotEmpty,
              child: FilledButton.icon(
                onPressed: openBasket,
                icon: AnimatedSwitcher(
                    duration: shopMotion(context, 270),
                    transitionBuilder: (child, a) => ScaleTransition(
                        scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack), child: child),
                    child: Badge.count(
                      key: ValueKey(_basketCount),
                      count: _basketCount,
                      isLabelVisible: _basketCount > 0,
                      child: const Icon(Icons.shopping_cart_outlined),
                    )),
                label: Text(_basket.isEmpty
                    ? strings.shopBasket
                    : strings.shopReviewBasket(ringgit(_basketTotal))),
              )),
        ),
      ),
    ]);
  }

  Iterable<String> get _basketIds => _basket.keys.map((item) => item.id);

  void _addToBasket(ShopItem item, int count) {
    setState(() => _basket.update(item, (n) => n + count, ifAbsent: () => count));
    _reportStage();
  }

  String _packLabel(BuildContext context, ShopItem item) {
    final s = appStrings(context);
    if (item.restaurant case final venue?) return venue.taxRate > 0 ? s.dineInclusive : venue.title;
    if (!item.canAddToBasket) return item.price == 0 ? s.shelfHousing : s.shelfUpfront;
    if (item.packSize == '1 h') return s.townTime;
    if (item.packSize != null) return item.packSize!;
    return item.type == ProductType.service || item.type == ProductType.entertainment
        ? s.townVisit : s.townSingle;
  }

  Map<ProductType, double> get _basketSpending {
    final totals = <ProductType, double>{};
    for (final entry in _basket.entries) {
      final total = widget.controller.pricedItem(entry.key).checkoutPrice * entry.value;
      totals.update(entry.key.type, (amount) => amount + total,
          ifAbsent: () => total);
    }
    return totals;
  }

  double _afterOuting(double cost) {
    final player = widget.controller.player!;
    final gaps = widget.controller.engine.essentialGapsFor(player, additions: _basketCoverage);
    return widget.controller.engine.projectedShoppingNet(player, basketTotal: _basketTotal + cost, basketIds: _basketIds)
        - (gaps[ProductType.groceries] ?? 0) - (gaps[ProductType.healthcare] ?? 0);
  }

  Map<ProductType, double> get _basketCoverage {
    final totals = _basketSpending;
    for (final entry in _basket.entries) {
      final bonus = widget.controller.engine.groceryCreditBonus(widget.controller.player!,
          entry.key.id, widget.controller.pricedItem(entry.key).price, entry.value);
      if (bonus != 0) totals.update(ProductType.groceries, (sum) => sum + bonus);
    }
    return totals;
  }

  double get _basketTotal => _basketSpending.values.fold(0, (a, b) => a + b);
  int get _basketCount => _basket.values.fold(0, (a, b) => a + b);
  int get unpaidItemCount => _basketCount;

  Widget _ideaCard(
      BuildContext context, ShoppingSituation situation, Map<ProductType, double> gaps) {
    final strings = appStrings(context);
    final (action, icon, destination) = switch (situation) {
      ShoppingSituation.pantry => ('Shop groceries', Icons.kitchen_outlined, StreetShop.grocer),
      ShoppingSituation.outing => (
          'Compare outings',
          Icons.local_activity_outlined,
          StreetShop.leisure
        ),
      ShoppingSituation.commute => (
          'Compare fares',
          Icons.directions_bus_outlined,
          StreetShop.transit
        ),
      ShoppingSituation.school => (
          'Find school supplies',
          Icons.backpack_outlined,
          StreetShop.bazaar
        ),
      ShoppingSituation.lunch => ('Compare lunches', Icons.lunch_dining_outlined, null),
    };
    return Card(
        child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(icon, size: 20),
                const SizedBox(width: 8),
                const Expanded(child: AppText('Shopping idea · Optional'))
              ]),
              const SizedBox(height: 6),
              Text(situation.title(strings), style: Theme.of(context).textTheme.titleLarge),
              Text(situation == ShoppingSituation.pantry
                  ? ((gaps[ProductType.groceries] ?? 0) > 0
                      ? strings.pantryGap(ringgit(gaps[ProductType.groceries]!))
                      : strings.pantryStocked)
                  : situation.prompt(strings)),
              if (situation == ShoppingSituation.outing)
                Text(strings.outingRoom(ringgit(_afterOuting(0)))),
              TextButton.icon(
                  onPressed: () => _enter(destination,
                      ids:
                          situation == ShoppingSituation.pantry ? null : situation.itemIds.toSet()),
                  label: AppText(action),
                  icon: const Icon(Icons.arrow_forward, size: 18),
                  iconAlignment: IconAlignment.end),
            ])));
  }

  Widget _questCard(BuildContext context, Quest quest, VoidCallback onCompare, {bool compact = false}) {
    if (compact) {
      final theme = Theme.of(context);
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Material(
          borderRadius: BorderRadius.circular(14),
          color: theme.colorScheme.tertiaryContainer.withValues(alpha: .55),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: quest.complete ? null : onCompare,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(children: [
                const Icon(Icons.stars_rounded, color: Color(0xffca8614)),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  AppText(_comparing ? quest.description : quest.title, style: theme.textTheme.titleSmall),
                  if (quest.complete) const AppText('XP added')
                  else Text(appStrings(context).compareProgress('${quest.progress}', '${quest.target}'),
                      style: theme.textTheme.bodySmall),
                ])),
                Text('+${quest.rewardXp} XP', style: theme.textTheme.labelLarge),
                if (!quest.complete) const Icon(Icons.chevron_right),
              ]),
            )),
        ),
      );
    }
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? const Color(0xffe9e1ff) : const Color(0xff392663);
    return Card(
        color: dark ? const Color(0xff373046) : const Color(0xfff0eaff),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: dark ? const Color(0xff9384ba) : const Color(0xffc6b6e9))),
        child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                AnimatedSwitcher(
                    duration: shopMotion(context, 320),
                    transitionBuilder: (child, a) => ScaleTransition(
                        scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack), child: child),
                    child: Icon(quest.complete ? Icons.stars_rounded : Icons.star_rounded,
                        key: ValueKey(quest.complete),
                        color: dark ? Colors.amberAccent : const Color(0xff9a5900))),
                const SizedBox(width: 8),
                const Expanded(child: AppText('XP quest')),
                DecoratedBox(
                    decoration: BoxDecoration(
                        color: const Color(0xffffdd85), borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                        child: Text('+${quest.rewardXp} XP',
                            style: const TextStyle(
                                color: Color(0xff493411), fontWeight: FontWeight.w900))))
              ]),
              const SizedBox(height: 6),
              AppText(quest.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: ink, fontWeight: FontWeight.w700)),
              AppText(quest.complete ? 'XP added' : quest.description),
              const SizedBox(height: 8),
              TweenAnimationBuilder<double>(
                  duration: shopMotion(context, 300),
                  tween: Tween(end: quest.progress / quest.target),
                  builder: (_, progress, child) =>
                      LinearProgressIndicator(value: progress, color: ink)),
              if (!quest.complete)
                TextButton(
                    onPressed: onCompare,
                    child: Text(appStrings(context)
                        .compareProgress('${quest.progress}', '${quest.target}'))),
            ])));
  }

  Future<void> openBasket() async {
    final guideCheckout = TutorialTargets.pointsTo(context, TutorialTarget.shop);
    final controller = widget.controller;
    var submitted = false;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      constraints: BoxConstraints(
        maxWidth: 600,
        maxHeight: MediaQuery.sizeOf(context).height * .9,
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, refresh) {
          final player = controller.player!;
          final strings = appStrings(context);
          final theme = Theme.of(context);
          final colors = theme.colorScheme;
          final total = _basketTotal;
          final meals = [
            for (final entry in _basket.entries)
              if (controller.pricedItem(entry.key).mealPrice case final price?)
                (name: entry.key.name, price: price, quantity: entry.value),
          ];
          final gaps = controller.engine
              .essentialGapsFor(player, additions: _basketCoverage);
          final net = controller.engine
              .projectedShoppingNet(player, basketTotal: total, basketIds: _basketIds);
          final benefits = shoppingBenefits(player.keptItems.followedBy(_basketIds));
          final catalog = ShopScreen.catalogForAge(player.age);
          final suggested = catalog.where((item) =>
              (item.id == 'basket' || item.id == 'clinic') && (gaps[item.type] ?? 0) > 0);
          final canPay = total - player.bankBalance <= 1e-8;
          void setQuantity(ShopItem item, int quantity) {
            setState(() {
              if (quantity == 0) {
                _basket.remove(item);
              } else {
                _basket[item] = quantity;
              }
            });
            _reportStage();
            refresh(() {});
          }

          void swap(ShopItem from, ShopItem to) {
            setState(() {
              final count = _basket.remove(from)!;
              _basket.update(to, (n) => n + count, ifAbsent: () => count);
            });
            refresh(() {});
          }

          return SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 10, 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: colors.primaryContainer,
                        foregroundColor: colors.onPrimaryContainer,
                        child: const Icon(Icons.shopping_cart_outlined),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(strings.shopBasket, style: theme.textTheme.titleLarge),
                            Text(strings.shopCartCount(_basketCount), style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    children: [
                      if (suggested.isNotEmpty)
                        Align(alignment: Alignment.centerLeft, child: TextButton.icon(
                          icon: const Icon(Icons.playlist_add),
                          label: Text(strings.shopPlanEssentials),
                          onPressed: () {
                            setState(() {
                              for (final item in suggested) {
                                _basket.update(item, (n) => n + 1, ifAbsent: () => 1);
                              }
                            });
                            _reportStage();
                            refresh(() {});
                          },
                        )),
                      if (_basket.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          child: Column(
                            children: [
                              Icon(Icons.remove_shopping_cart_outlined, size: 48, color: colors.outline),
                              const SizedBox(height: 12),
                              Text(strings.shopEmptyBasket, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
                              const SizedBox(height: 8),
                              FilledButton.tonal(
                                onPressed: () => Navigator.pop(context),
                                child: Text(strings.shopContinueShopping),
                              ),
                            ],
                          ),
                        )
                      else ...[
                        for (final entry in _basket.entries)
                          _basketCard(context, entry.key, entry.value,
                              (quantity) => setQuantity(entry.key, quantity),
                              catalog, (other) => swap(entry.key, other)),
                        if (meals.isNotEmpty) ...[
                          DiningReceipt(lines: meals),
                        ],
                        const SizedBox(height: 12),
                        if (player.dueEffect.canResolveInShop)
                          if (player.followUpWith(_basketIds) == FollowUp.settled)
                            Text(strings.townAvoid, style: theme.textTheme.titleSmall)
                          else
                            EventReminder(player.dueEffect, strings.townLater),
                        if (benefits != noChange) ...[
                          Text(strings.townBenefits, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 5),
                          MeterChanges(benefits),
                          Text(meals.isEmpty ? strings.townLimit : strings.dineOnce, style: theme.textTheme.bodySmall),
                          const SizedBox(height: 12),
                        ],
                        Text(strings.shopNeedsAfterBasket, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 6),
                        ShoppingNeeds(gaps: gaps, showChips: true),
                        const SizedBox(height: 12),
                        CheckoutForecast(
                          cash: player.bankBalance - total,
                          net: net,
                          goal: player.takeHome > 0
                              ? controller.engine.shoppingSavingsGoal(player) : null,
                        ),
                      ],
                    ],
                  ),
                ),
                if (_basket.isNotEmpty) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (!canPay)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(strings.debtSettlementShortfall(ringgit(total - player.bankBalance)), style: TextStyle(color: colors.error)),
                          ),
                        TutorialPointer(active: guideCheckout && canPay,
                          child: FilledButton.icon(
                          onPressed: !canPay || submitted
                              ? null
                              : () {
                                  if (submitted) return;
                                  submitted = true;
                                  final error = controller.buyBasket(_basket);
                                  if (error != null) {
                                    submitted = false;
                                    showMessage(this.context, error);
                                    return;
                                  }
                                  setState(_basket.clear);
                                  Navigator.pop(context);
                                  _reportStage();
                                  TutorialTargets.report(this.context,TutorialTarget.shop);
                                  showMessage(this.context, strings.shopBasketPurchased(ringgit(total), ringgit(net)));
                                },
                          icon: const Icon(Icons.payments_outlined),
                          label: Text(strings.shopCheckout(ringgit(total))),
                        )),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _basketCard(BuildContext context, ShopItem item, int quantity, ValueChanged<int> setQuantity,
      List<ShopItem> catalog, ValueChanged<ShopItem> swap) {
    final strings = appStrings(context);
    final theme = Theme.of(context);
    final price = widget.controller.pricedItem;
    final unitPrice = price(item).checkoutPrice;
    // Only offer a direct substitution for the same pack size or school need.
    final alternative = const {'premium_rice', 'rice', 'school_backpack'}.contains(item.id)
        ? comparisonOptions(item, catalog, price).firstOrNull : null;
    final saved = alternative == null ? 0.0 : (unitPrice - price(alternative).price) * quantity;
    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: theme.colorScheme.outlineVariant))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                SizedBox.square(dimension: 52, child: _itemImage(item, cacheWidth: 156)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(item.name, style: theme.textTheme.titleSmall),
                      Text(strings.shopUnitPrice(ringgit(unitPrice)), style: theme.textTheme.bodySmall),
                      if (item.benefit != noChange) MeterChanges(item.benefit, compact: true),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: strings.shopRemoveItem(translate(context, item.name)),
                  onPressed: () => setQuantity(0),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                QuantityStepper(
                  quantity: quantity,
                  onDecrease: () => setQuantity(quantity - 1),
                  onIncrease: () => setQuantity(quantity + 1),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(ringgit(unitPrice * quantity),
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                ),
              ],
            ),
            if (alternative != null && saved > .005)
              TextButton.icon(
                key: ValueKey('swap-${item.id}'),
                style: TextButton.styleFrom(alignment: Alignment.centerLeft),
                onPressed: () => swap(alternative),
                icon: const Icon(Icons.savings_outlined, size: 19),
                label: Text(strings.shelfSwap(translate(context, alternative.name), ringgit(saved))),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _openItem(ShopItem originalItem) async {
    final guideAdd = originalItem.type == ProductType.groceries &&
        TutorialTargets.pointsTo(context, TutorialTarget.shop);
    final item = widget.controller.pricedItem(originalItem);
    widget.controller.recordCatalogView(item);
    var submitted = false;
    var quantity = 1;
    final canChooseQuantity = item.canAddToBasket;
    final options = comparisonOptions(originalItem,
        ShopScreen.catalogForAge(widget.controller.player!.age), widget.controller.pricedItem);
    final compare = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: _itemImage(item),
                ),
                const SizedBox(height: 14),
                AppText(item.name,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                AppText(item.description),
                if (item.mealPrice case final price?) ...[
                  DiningReceipt(lines: [(name: item.name, price: price, quantity: quantity)]),
                ],
                if (item.restaurant == null && item.canAddToBasket && item.price != originalItem.price)
                  Text(appStrings(context).shopChoicePrice(ringgit(item.price), ringgit(originalItem.price))),
                if (ShoppingSituation.outing.itemIds.contains(item.id))
                  Text(appStrings(context).afterOuting(ringgit(_afterOuting(item.checkoutPrice * quantity)))),
                if (item.benefit != noChange) ...[
                  const SizedBox(height: 10),
                  Text(appStrings(context).townBenefits, style: Theme.of(context).textTheme.titleSmall),
                  MeterChanges(item.benefit),
                  Text(item.restaurant != null ? appStrings(context).dineOnce : widget.controller.player!.keptItems.followedBy(_basketIds).contains(item.id)
                      ? appStrings(context).townKept : appStrings(context).townLimit,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
                if (isLaptopSolution(item.id) && widget.controller.player!.dueEffect.canResolveInShop)
                  Text(appStrings(context).townAvoid, style: Theme.of(context).textTheme.titleSmall),
                if (Quest.comparisonItems(false).contains(item.id) && !widget.controller.player!.isMinor)
                  Text('${appStrings(context).townCredit} · ${ringgit(widget.controller.player!.cpiPrice(28, '01'))}'),
                if (Quest.comparisonItems(false).contains(item.id)) Text('${ringgit(item.price / 5)} / kg', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 18),
                if (canChooseQuantity)
                  Row(children: [
                    Expanded(
                      child: Text(appStrings(context).purchaseQuantityLabel),
                    ),
                    QuantityStepper(
                      quantity: quantity,
                      onDecrease: quantity > 1
                          ? () => setState(() => quantity--)
                          : null,
                      onIncrease: (quantity + 1) * item.checkoutPrice <=
                              widget.controller.player!.bankBalance
                          ? () => setState(() => quantity++)
                          : null,
                    ),
                  ]),
                for (final plan in item.allowedPlans)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: TutorialPointer(active: guideAdd && canChooseQuantity,
                        child: FilledButton.tonal(
                        onPressed: () {
                          if (submitted) return;
                          submitted = true;
                          if (item.canAddToBasket) {
                            _addToBasket(originalItem, quantity);
                            Navigator.pop(context);
                            return;
                          }
                          final error = widget.controller
                              .buy(originalItem, plan, quantity: quantity);
                          final message = error ??
                              appStrings(context).addedSuccessfully(
                                  translate(context, item.name));
                          Navigator.pop(context);
                          showMessage(this.context, message);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          child: item.canAddToBasket
                              ? Text(appStrings(context).shopAddToBasket(
                                  ringgit(item.checkoutPrice * quantity)))
                              : AppText(_planLabel(item, plan, quantity)),
                        ),
                      )),
                    ),
                  ),
                if (options.isNotEmpty)
                  Center(child: TextButton.icon(
                    onPressed: () => Navigator.pop(context, true),
                    icon: const Icon(Icons.compare_arrows_rounded),
                    label: Text(appStrings(context).shelfVersus))),
              ],
            ),
          ),
        ),
      ),
    );
    if (mounted && compare == true) await _compare(originalItem, options);
  }

  String _planLabel(ShopItem item, PaymentPlan plan, int quantity) =>
      switch (plan) {
        PaymentPlan.full => appStrings(context)
            .payInFull(translate(context, (ringgit(item.price)).toString())),
        PaymentPlan.instalment => appStrings(context).message10DepositMo(
            translate(context, (ringgit(money(item.price * .1))).toString()),
            translate(context, (ringgit(item.monthlyPayment)).toString())),
        PaymentPlan.rent => appStrings(context).rentMo(
            translate(context, (ringgit(item.monthlyPayment)).toString())),
        PaymentPlan.once =>
          appStrings(context).buy(ringgit(item.checkoutPrice * quantity)),
      };

  Widget _itemImage(ShopItem item, {int cacheWidth = 384}) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          item.imageAsset,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.contain,
          cacheWidth: cacheWidth,
          semanticLabel: translate(context, item.name),
          errorBuilder: (context, error, stackTrace) => _imagePlaceholder(item),
        ),
      );

  Widget _imagePlaceholder(ShopItem item) => Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child:
            Icon(_itemIcon(item), color: Theme.of(context).colorScheme.primary),
      );

  IconData _itemIcon(ShopItem item) => switch (item.type) {
        ProductType.tech => Icons.devices,
        ProductType.fashion => Icons.checkroom,
        ProductType.beauty => Icons.spa,
        ProductType.food => Icons.restaurant,
        ProductType.subscription => Icons.subscriptions,
        ProductType.delivery => Icons.delivery_dining,
        ProductType.entertainment => Icons.confirmation_number,
        ProductType.home || ProductType.car => assetIcon(item.icon),
        ProductType.groceries => Icons.shopping_basket_rounded,
        ProductType.transport => Icons.commute_rounded,
        ProductType.healthcare => Icons.health_and_safety_rounded,
        ProductType.service => Icons.home_repair_service_rounded,
        ProductType.utilities => Icons.bolt_rounded,
      };
}
