import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  ProductType? filter;

  static const catalog = <ShopItem>[
    ShopItem(id: 'kampung_home', name: 'Rumah Kampung', type: ProductType.home, price: 95000, monthlyPayment: 720, description: 'A modest freehold home with room to grow.', icon: 'kampung', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'flat_home', name: 'Flat Bandar', type: ProductType.home, price: 180000, monthlyPayment: 1350, description: 'Compact city living near transit.', icon: 'flat', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'terrace_home', name: 'Rumah Teres', type: ProductType.home, price: 420000, monthlyPayment: 2900, description: 'A practical family terrace house.', icon: 'terrace', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'condo_rent', name: 'Condo Sewa', type: ProductType.home, price: 0, monthlyPayment: 1850, description: 'A rented condominium with shared facilities.', icon: 'condo', allowedPlans: [PaymentPlan.rent]),
    ShopItem(id: 'bungalow', name: 'Banglo Mewah', type: ProductType.home, price: 1450000, monthlyPayment: 8800, description: 'A prestige home for a resilient household.', icon: 'bungalow', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'compact', name: 'Kereta Kompak', type: ProductType.car, price: 48000, monthlyPayment: 620, description: 'Fuel-efficient everyday transport.', icon: 'compact_car', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'sedan', name: 'Sedan Keluarga', type: ProductType.car, price: 92000, monthlyPayment: 1080, description: 'Comfort and boot space for the family.', icon: 'sedan', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'ev', name: 'EV Bandar', type: ProductType.car, price: 155000, monthlyPayment: 1720, description: 'Electric driving with lower routine fuel cost.', icon: 'ev', allowedPlans: [PaymentPlan.full, PaymentPlan.instalment]),
    ShopItem(id: 'basket', name: 'Bakul Dapur', type: ProductType.groceries, price: 130, description: 'Rice, vegetables, protein and staples.', icon: 'basket'),
    ShopItem(id: 'bulk', name: 'Pantry Bulk Pack', type: ProductType.groceries, price: 290, description: 'Larger-value household pantry bundle.', icon: 'bulk'),
    ShopItem(id: 'pass', name: 'Transit Monthly Pass', type: ProductType.transport, price: 100, description: 'Predictable public-transport spending.', icon: 'pass'),
    ShopItem(id: 'service', name: 'Vehicle Service', type: ProductType.transport, price: 260, description: 'Preventive maintenance before a breakdown.', icon: 'service'),
    ShopItem(id: 'clinic', name: 'Clinic Visit', type: ProductType.healthcare, price: 85, description: 'Primary-care consultation and basic medicine.', icon: 'clinic'),
    ShopItem(id: 'dental', name: 'Dental Check-up', type: ProductType.healthcare, price: 160, description: 'Routine examination and cleaning.', icon: 'dental'),
    ShopItem(id: 'internet', name: 'Home Internet', type: ProductType.service, price: 129, description: 'One month of household connectivity.', icon: 'internet'),
    ShopItem(id: 'childcare', name: 'Childcare Day Pack', type: ProductType.service, price: 180, description: 'Flexible supervised childcare support.', icon: 'childcare'),
    ShopItem(id: 'repair', name: 'Home Repair Visit', type: ProductType.service, price: 220, description: 'Basic plumbing or electrical call-out.', icon: 'repair'),
    ShopItem(id: 'donation', name: 'Community Contribution', type: ProductType.service, price: 250, description: 'Support a verified local community programme.', icon: 'donation'),
  ];

  @override
  Widget build(BuildContext context) {
    final items = catalog.where((item) => filter == null || item.type == filter).toList();
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SectionTitle('Goods & services', subtitle: 'Browse homes, cars and everyday household needs.')),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              ChoiceChip(label: const Text('All'), selected: filter == null, onSelected: (_) => setState(() => filter = null)),
              ...ProductType.values.map((type) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(label: Text(_typeName(type)), selected: filter == type, onSelected: (_) => setState(() => filter = type)),
                  )),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.sizeOf(context).width > 760 ? 3 : 2,
              childAspectRatio: MediaQuery.sizeOf(context).width > 430 ? .86 : .68,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _openItem(item),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(width: 46, height: 46, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)), child: Icon(_itemIcon(item), color: Theme.of(context).colorScheme.primary)),
                      const Spacer(),
                      Text(_typeName(item.type).toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1, color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 5),
                      Text(item.price == 0 ? '${ringgit(item.monthlyPayment)}/mo' : ringgit(item.price), style: const TextStyle(fontWeight: FontWeight.w800)),
                    ]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openItem(ShopItem item) async {
    widget.controller.recordCatalogView(item);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(_itemIcon(item), size: 46, color: Theme.of(context).colorScheme.primary),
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
                        final error = widget.controller.buy(item, plan);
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

  String _typeName(ProductType type) => switch (type) {
        ProductType.home => 'Homes',
        ProductType.car => 'Cars',
        ProductType.groceries => 'Groceries',
        ProductType.transport => 'Transport',
        ProductType.healthcare => 'Healthcare',
        ProductType.service => 'Services',
      };

  IconData _itemIcon(ShopItem item) => switch (item.type) {
        ProductType.home || ProductType.car => assetIcon(item.icon),
        ProductType.groceries => Icons.shopping_basket_rounded,
        ProductType.transport => Icons.commute_rounded,
        ProductType.healthcare => Icons.health_and_safety_rounded,
        ProductType.service => Icons.home_repair_service_rounded,
      };
}
