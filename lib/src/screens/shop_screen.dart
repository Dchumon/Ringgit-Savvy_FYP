import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, required this.controller});
  final GameController controller;

  static List<ShopItem> catalogForAge(int age) {
    if (age >= 18) return _ShopScreenState.catalog;
    const excludedIds = {
      'weekend_getaway', 'service', 'electricity_bill', 'water_bill',
      'cooking_gas', 'internet', 'childcare', 'repair', 'donation',
      'basket', 'bulk', 'grocery_delivery', 'specialty_coffee',
    };
    return [
      ..._ShopScreenState.catalog.where((item) =>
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
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  ProductType? filter;
  int page = 0;
  static const pageSize = 9;

  static const catalog = <ShopItem>[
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
    final isMinor = widget.controller.player!.isMinor;
    final ageCatalog = ShopScreen.catalogForAge(widget.controller.player!.age);
    final categories = ProductType.values.where((type) => ageCatalog.any((item) => item.type == type)).toList();
    final activeFilter = categories.contains(filter) ? filter : null;
    final items = ageCatalog.where((item) => activeFilter == null || item.type == activeFilter).toList();
    final pageCount = (items.length + pageSize - 1) ~/ pageSize;
    if (page >= pageCount) page = pageCount > 0 ? pageCount - 1 : 0;
    final visibleItems = items.skip(page * pageSize).take(pageSize).toList();
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SectionTitle('Goods & services', subtitle: '${isMinor ? 'Browse school essentials, snacks, hobbies and everyday purchases.' : 'Browse everyday goods, services and household assets.'}\n${widget.controller.pricingDescription}')),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              ChoiceChip(
                  label: const Text('All'),
                  selected: activeFilter == null,
                  onSelected: (_) => setState(() {
                        filter = null;
                        page = 0;
                      })),
              ...categories.map((type) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                        label: Text(type.label),
                        selected: activeFilter == type,
                        onSelected: (_) => setState(() {
                              filter = type;
                              page = 0;
                            })),
                  )),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisExtent: 142,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: visibleItems.length,
            itemBuilder: (context, index) {
              final originalItem = visibleItems[index];
              final item = widget.controller.pricedItem(originalItem);
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _openItem(originalItem),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(child: _itemImage(item)),
                      const SizedBox(height: 5),
                      Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 5),
                      Text(item.price == 0 ? '${ringgit(item.monthlyPayment)}/mo' : ringgit(item.price), maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelSmall),
                    ]),
                  ),
                ),
              );
            },
          ),
        ),
        if (pageCount > 1)
          SliverToBoxAdapter(
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton(
                tooltip: 'Previous shop page',
                onPressed: page > 0 ? () => setState(() => page--) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text('Page ${page + 1} of $pageCount'),
              IconButton(
                tooltip: 'Next shop page',
                onPressed: page + 1 < pageCount ? () => setState(() => page++) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ]),
          ),
      ],
    );
  }

  Future<void> _openItem(ShopItem originalItem) async {
    final item = widget.controller.pricedItem(originalItem);
    widget.controller.recordCatalogView(item);
    var submitted = false;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: 150, width: double.infinity, child: _itemImage(item)),
            const SizedBox(height: 14),
            Text(item.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(item.description),
            const SizedBox(height: 18),
            ...item.allowedPlans.map((plan) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.tonal(
                      onPressed: () {
                        if (submitted) return;
                        submitted = true;
                        final error = widget.controller.buy(originalItem, plan);
                        Navigator.pop(context);
                        showMessage(this.context, error ?? '${item.name} added successfully.');
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        child: Text(_planLabel(item, plan)),
                      ),
                    ),
                  ),
                )),
          ]),
        ),
      ),
    );
  }

  String _planLabel(ShopItem item, PaymentPlan plan) => switch (plan) {
        PaymentPlan.full => 'Pay in full · ${ringgit(item.price)}',
        PaymentPlan.instalment => '10% deposit · ${ringgit(item.price * .1)} + ${ringgit(item.monthlyPayment)}/mo',
        PaymentPlan.rent => 'Rent · ${ringgit(item.monthlyPayment)}/mo',
        PaymentPlan.once => 'Buy · ${ringgit(item.price)}',
      };

  Widget _itemImage(ShopItem item) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          'assets/images/shop/${item.id}.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.contain,
          cacheWidth: 384,
          semanticLabel: item.name,
          errorBuilder: (context, error, stackTrace) => _imagePlaceholder(item),
        ),
      );

  Widget _imagePlaceholder(ShopItem item) => Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(_itemIcon(item), color: Theme.of(context).colorScheme.primary),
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
