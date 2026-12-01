import 'models.dart';

enum ShoppingLesson {
  unitPrice('shopping_unit_price', 'Compare the unit price'),
  deal('shopping_deal', 'Spot the deal trap'),
  needs('shopping_needs', 'Cover needs first');

  const ShoppingLesson(this.id, this.title);

  final String id;
  final String title;

  static ShoppingLesson forMonth(int month) =>
      values[(month - 1) % values.length];

  Quest get quest => Quest(
        id: id,
        title: title,
        description: 'Make a smart choice in a Shop practice scenario.',
        target: 1,
        rewardXp: 50,
      );
}
