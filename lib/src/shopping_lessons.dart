import 'models.dart';

enum ShoppingLesson {
  unitPrice('shopping_unit_price', 'Compare the unit price'),
  deal('shopping_deal', 'Spot the deal trap'),
  needs('shopping_needs', 'Cover needs first'),
  allowance('shopping_allowance', 'Stretch your lunch allowance'),
  borrowing('shopping_borrowing', 'Compare total repayments'),
  goal('shopping_goal', 'Save for a school bag'),
  annual('shopping_annual', 'Prepare for an annual bill');

  const ShoppingLesson(this.id, this.title);

  final String id;
  final String title;

  static ShoppingLesson forMonth(int month, {bool minor = false}) => [
        unitPrice,
        deal,
        needs,
        minor ? allowance : borrowing,
        minor ? goal : annual
      ][(month - 1) % 5];

  static ShoppingLesson forPlayer(PlayerState player) {
    final saved = values.where((lesson) => player.quests.any((q) => q.id == lesson.id)).firstOrNull;
    return saved ?? forMonth(player.month, minor: player.isMinor);
  }

  Quest get quest => Quest(
        id: id,
        title: title,
        description: 'Make a smart choice in a Shop practice scenario.',
        target: 1,
        rewardXp: 50,
      );
}
