part of 'models.dart';

/// The saved quest ID is the cursor. Every other topic is offered before
/// repeating, even after a reload or when a student turns 18.
class PriceChallenge {
  const PriceChallenge(this.quest, this.items, this.conflicts);
  final Quest quest;
  final Set<String> items;
  final Set<String> conflicts;

  static const shared = <String, PriceChallenge>{
    'price_breakfast': PriceChallenge(
        Quest(
            id: 'price_breakfast',
            title: 'Breakfast on a budget',
            description: 'Compare nasi lemak and roti canai.',
            target: 2,
            rewardXp: 40),
        {'nasi_lemak', 'roti_canai'},
        {'meal_cost', 'compare_menus'}),
    'price_fares': PriceChallenge(
        Quest(
            id: 'price_fares',
            title: 'Cheapest commute',
            description:
                'Compare two fares for the bus, train or ride-hailing.',
            target: 2,
            rewardXp: 40),
        {'bus_ticket', 'train_fare', 'ride_hailing_trip'},
        {'fares', 'transit_plan'}),
    'price_drinks': PriceChallenge(
        Quest(
            id: 'price_drinks',
            title: 'Better value drinks',
            description:
                'Compare two drinks from teh tarik, bubble tea and lemon tea.',
            target: 2,
            rewardXp: 40),
        {'teh_tarik', 'bubble_tea', 'lemon_tea'},
        {'meal_cost', 'compare_menus'}),
    'price_health': PriceChallenge(
        Quest(
            id: 'price_health',
            title: 'Affordable healthcare',
            description: 'Compare a first aid kit and a thermometer.',
            target: 2,
            rewardXp: 40),
        {'first_aid_kit', 'thermometer'},
        {'care_prices', 'health_ready'}),
    'price_dining': PriceChallenge(
        Quest(
            id: 'price_dining',
            title: 'Dining decisions',
            description:
                'Compare the final prices of a chicken burger and chicken chop at two restaurants.',
            target: 2,
            rewardXp: 40),
        {'chicken_burger', 'chicken_chop'},
        {'meal_cost', 'compare_menus'}),
    'price_essentials': PriceChallenge(
        Quest(
            id: 'price_essentials',
            title: 'Household essentials',
            description: 'Check the prices of shampoo and body wash.',
            target: 2,
            rewardXp: 40),
        {'shampoo', 'body_wash'},
        <String>{}),
    'price_snacks': PriceChallenge(
        Quest(
            id: 'price_snacks',
            title: 'Snack smart',
            description: 'Compare the prices of kuih and a fruit cup.',
            target: 2,
            rewardXp: 40),
        {'kuih', 'fruit_cup'},
        {'meal_cost', 'compare_menus'}),
    'price_digital': PriceChallenge(
        Quest(
            id: 'price_digital',
            title: 'Digital subscriptions',
            description:
                'Compare two passes for music, video or digital books.',
            target: 2,
            rewardXp: 40),
        {'music_streaming_pass', 'video_streaming_pass', 'digital_book_pass'},
        {'subscriptions', 'day_out'}),
    'price_meals': PriceChallenge(
        Quest(
            id: 'price_meals',
            title: 'Eating in or out',
            description:
                'Compare a pack of ten eggs with ready-made sandwiches.',
            target: 2,
            rewardXp: 40),
        {'eggs', 'sandwiches'},
        {'meal_cost', 'groceries', 'compare_menus'}),
  };

  static final _adult = PriceChallenge(Quest.priceComparison(false),
      Quest.comparisonItems(false), const {'groceries'});
  static final _student = PriceChallenge(Quest.priceComparison(true),
      Quest.comparisonItems(true), const {'school_lunch', 'meal_cost'});

  static PriceChallenge? lookup(String id) => switch (id) {
        'compare_pantry' => _adult,
        'compare_lunch' => _student,
        _ => shared[id],
      };

  static PriceChallenge forMonth(bool minor, int month, Set<String> previous) {
    final cycle = [minor ? _student : _adult, ...shared.values];
    final index = cycle.indexWhere((c) => previous.contains(c.quest.id));
    if (previous.contains('compare_lunch') && !minor) return cycle[1];
    return cycle[(index < 0 ? month - 1 : index + 1) % cycle.length];
  }
}
