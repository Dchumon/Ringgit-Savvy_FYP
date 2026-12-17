import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'tutorial_pointer.dart';

enum StreetShop {
  grocer('Seri Pagi', 'Groceries', [ProductType.groceries]),
  transit('Stesen Merpati', 'Transport', [ProductType.transport]),
  hospital('Hospital Seri Bayu', 'Healthcare', [ProductType.healthcare]),
  dealer('Motor Kenari', 'Cars', [ProductType.car]),
  bank('Bank Seri Makmur', 'Banking services', []),
  airport('Lapangan Terbang Seri Bayu', 'Services · Flights', []),
  cafe('Warung Sudut Kita', 'Food & Snacks',
      [ProductType.food, ProductType.delivery]),
  express('Ayam Express', 'Fast food', [ProductType.food]),
  seri('Dapur Seri', 'Casual dining', [ProductType.food]),
  pharmacy('Farmasi Bunga Raya', 'Beauty & Skincare', [ProductType.beauty]),
  bazaar('Bazar Pelangi', 'Leisure & lifestyle', [
    ProductType.entertainment,
    ProductType.fashion,
    ProductType.tech,
    ProductType.subscription
  ]),
  workshop('Bengkel Maju', 'Repair workshop', [ProductType.service]),
  thrift(
      'Kedai Kitar', 'Thrift store', [ProductType.tech, ProductType.fashion]),
  leisure('Ria Arena', 'Entertainment centre', [ProductType.entertainment]),
  agency('Wisma Sentosa', 'Property & services',
      [ProductType.home, ProductType.service, ProductType.utilities]);

  const StreetShop(this.title, this.department, this.types);
  final String title;
  final String department;
  final List<ProductType> types;
  // Keep the catalogue searchable as a whole, with one home for each item.
  bool stocks(ShopItem item) {
    if (item.type == ProductType.food) {
      return this ==
          switch (item.restaurant) {
            Restaurant.express => express,
            Restaurant.seri => seri,
            _ => cafe,
          };
    }
    final specialist = switch (item.id) {
      'laptop_repair' ||
      'shoe_repair' ||
      'phone_repair' ||
      'repair' =>
        workshop,
      'used_laptop' || 'used_backpack' || 'pre_loved_denim_jacket' => thrift,
      'roller_skating' ||
      'karaoke' ||
      'cinema_ticket' ||
      'bowling_session' ||
      'museum_entry' ||
      'concert_ticket' ||
      'fitness_class' =>
        leisure,
      _ => null,
    };
    if (specialist != null) return this == specialist;
    return this != workshop &&
        this != thrift &&
        this != leisure &&
        types.contains(item.type);
  }

  String get image => this == airport ? 'assets/images/street/airport.png' : 'assets/images/street/$name.jpg';
}

Duration shopMotion(BuildContext context, int ms) =>
    MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Duration(milliseconds: ms);

class ShopStreet extends StatefulWidget {
  const ShopStreet(
      {super.key,
      required this.onEnter,
      required this.guide,
      required this.shops,
      required this.onSearch});
  final ValueChanged<StreetShop> onEnter;
  final bool guide;
  final VoidCallback onSearch;
  final List<StreetShop> shops;

  @override
  State<ShopStreet> createState() => _ShopStreetState();
}

class _ShopStreetState extends State<ShopStreet> {
  final scroll = ScrollController();
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  Future<void> _directory() async {
    final selected = await showModalBottomSheet<StreetShop>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        showDragHandle: true,
        constraints: BoxConstraints(
            maxWidth: 780, maxHeight: MediaQuery.sizeOf(context).height * .85),
        builder: (context) => SafeArea(
            top: false,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 8, 12),
                  child: Row(children: [
                    const _DirectoryIcon(),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(appStrings(context).townDirectory,
                            style: Theme.of(context).textTheme.titleLarge)),
                    IconButton(
                        onPressed: () => Navigator.pop(context),
                        tooltip: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                        icon: const Icon(Icons.close_rounded)),
                  ])),
              Flexible(
                  child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 18),
                      child: LayoutBuilder(builder: (context, c) {
                        final scale =
                            MediaQuery.textScalerOf(context).scale(14) / 14;
                        final n =
                            (c.maxWidth / (140 * scale)).floor().clamp(1, 4);
                        return Wrap(spacing: 10, runSpacing: 10, children: [
                          for (final shop in widget.shops)
                            SizedBox(
                                width: (c.maxWidth - 10 * (n - 1)) / n,
                                child: _Storefront(
                                    shop: shop,
                                    onTap: () => Navigator.pop(context, shop)))
                        ]);
                      })))
            ])));
    if (mounted && selected != null) widget.onEnter(selected);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        final width = (c.maxWidth * .56).clamp(176.0, 238.0);
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final s = appStrings(context);
        void move(int step) {
          final target = (scroll.offset + step * (width + 12))
              .clamp(0.0, scroll.position.maxScrollExtent);
          final duration = shopMotion(context, 300);
          if (duration == Duration.zero) {
            scroll.jumpTo(target);
          } else {
            scroll.animateTo(target,
                duration: duration, curve: Curves.easeOutCubic);
          }
        }

        final actions = Row(mainAxisSize: MainAxisSize.min, children: [
          Tooltip(
              message: s.townDirectory,
              child: TextButton.icon(
                  onPressed: _directory,
                  icon: const _DirectoryIcon(),
                  label: Text(s.townDirectory))),
          IconButton(
              tooltip: s.shopSearchItems,
              onPressed: widget.onSearch,
              icon: const Icon(Icons.search_rounded)),
          if (c.maxWidth > 360 * scale) ...[
            IconButton(
                tooltip: MaterialLocalizations.of(context).previousPageTooltip,
                onPressed: () => move(-1),
                icon: const Icon(Icons.chevron_left)),
            IconButton(
                tooltip: MaterialLocalizations.of(context).nextPageTooltip,
                onPressed: () => move(1),
                icon: const Icon(Icons.chevron_right)),
          ]
        ]);
        final title = AppText('Shopping street',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w900));
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 8, 6),
              child: c.maxWidth < 480 * scale
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          title,
                          FittedBox(fit: BoxFit.scaleDown, child: actions)
                        ])
                  : Row(children: [Expanded(child: title), actions])),
          SizedBox(
              height: width + 19 + 54 * scale,
              child: ListView.separated(
                  controller: scroll,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: widget.shops.length,
                  separatorBuilder: (_, index) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => SizedBox(
                      width: width,
                      child: TutorialPointer(
                          active: widget.guide && i == 0,
                          child: _Storefront(
                              shop: widget.shops[i],
                              street: true,
                              onTap: () => widget.onEnter(widget.shops[i])))))),
        ]);
      });
}

class _DirectoryIcon extends StatelessWidget {
  const _DirectoryIcon();
  static const path = 'assets/images/street/directory.jpg';
  @override
  Widget build(BuildContext context) => ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child:
          Image.asset(path, width: 34, height: 34, cacheWidth: 102, excludeFromSemantics: true));
}

class _Storefront extends StatelessWidget {
  const _Storefront(
      {required this.shop, required this.onTap, this.street = false});
  final StreetShop shop;
  final VoidCallback onTap;
  final bool street;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
        color: theme.colorScheme.surfaceContainerLow,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(19),
            side: BorderSide(color: theme.colorScheme.outlineVariant)),
        child: InkWell(
            onTap: onTap,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                      aspectRatio: 1,
                      child: Stack(fit: StackFit.expand, children: [
                        Image.asset(shop.image, cacheWidth: shop == StreetShop.airport ? 960 : 512,
                            alignment: shop == StreetShop.airport ? const Alignment(.42,0) : Alignment.center,
                            fit: BoxFit.cover, excludeFromSemantics: true),
                        if (street &&
                            const {
                              StreetShop.transit,
                              StreetShop.dealer,
                              StreetShop.hospital
                            }.contains(shop) &&
                            !MediaQuery.disableAnimationsOf(context))
                          Positioned(
                              left: 0,
                              right: 0,
                              bottom: 1,
                              height: 24,
                              child: ExcludeSemantics(
                                  child: TweenAnimationBuilder<double>(
                                      duration: shopMotion(context, 1800),
                                      curve: Curves.easeInOut,
                                      tween: Tween(begin: -1.7, end: 1.7),
                                      builder: (_, x, child) => Align(
                                          alignment: Alignment(x, 0),
                                          child: child),
                                      child: CustomPaint(
                                          size: const Size(45, 24),
                                          painter: _TownVehicle(shop))))),
                      ])),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(11, 8, 8, 9),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Expanded(
                                  child: Text(shop.title,
                                      maxLines: street ? 1 : 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w900))),
                              if (street)
                                Icon(Icons.arrow_forward_rounded,
                                    size: 17, color: theme.colorScheme.primary),
                            ]),
                            AppText(shop.department,
                                maxLines: street ? 2 : 3,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant)),
                          ]))
                ])));
  }
}

class _TownVehicle extends CustomPainter {
  const _TownVehicle(this.shop);
  final StreetShop shop;

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = const Color(0xff24453e);
    final fill = Paint();
    void box(
        double x, double y, double w, double h, Color color, double radius) {
      final shape = RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, w, h), Radius.circular(radius));
      canvas.drawRRect(shape, ink);
      canvas.drawRRect(shape.deflate(1.3), fill..color = color);
    }

    final bus = shop == StreetShop.transit;
    final ambulance = shop == StreetShop.hospital;
    final body = bus
        ? const Color(0xffffb942)
        : ambulance
            ? Colors.white
            : const Color(0xfffc7355);
    box(7, bus ? 2 : 5, 28, 12, body, 5);
    box(2, bus ? 3 : 10, 40, bus ? 16 : 10, body, 4);
    for (final x in bus ? [7.0, 17.0, 27.0] : [12.0, 22.0]) {
      box(x, bus ? 6 : 6, 8, 6, const Color(0xff9fe3eb), 2);
    }
    if (ambulance) {
      canvas.drawRect(
          const Rect.fromLTWH(5, 12, 7, 2), fill..color = Colors.red);
      canvas.drawRect(const Rect.fromLTWH(7, 10, 2, 7), fill);
    }
    for (final x in [10.0, 33.0]) {
      canvas.drawCircle(Offset(x, 19), 4, ink);
      canvas.drawCircle(Offset(x, 19), 1.5, fill..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(_TownVehicle old) => old.shop != shop;
}
