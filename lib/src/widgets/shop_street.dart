import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'tutorial_pointer.dart';

enum StreetShop {
  grocer('Seri Pagi', 'Groceries', [ProductType.groceries]),
  transit('Stesen Merpati', 'Transport', [ProductType.transport]),
  hospital('Hospital Seri Bayu', 'Healthcare', [ProductType.healthcare]),
  dealer('Motor Kenari', 'Cars', [ProductType.car]),
  cafe('Warung Sudut Kita', 'Food & Snacks', [ProductType.food, ProductType.delivery]),
  pharmacy('Farmasi Bunga Raya', 'Beauty & Skincare', [ProductType.beauty]),
  bazaar('Bazar Pelangi', 'Leisure & lifestyle',
      [ProductType.entertainment, ProductType.fashion, ProductType.tech, ProductType.subscription]),
  agency('Wisma Sentosa', 'Property & services',
      [ProductType.home, ProductType.service, ProductType.utilities]);

  const StreetShop(this.title, this.department, this.types);
  final String title;
  final String department;
  final List<ProductType> types;
  String get image => 'assets/images/street/$name.jpg';
}

Duration shopMotion(BuildContext context, int ms) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : Duration(milliseconds: ms);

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

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
        final width = (constraints.maxWidth * .73).clamp(200.0, 345.0);
        final height = (width * .78).clamp(170.0, 255.0);
        void move(int direction) {
          final target =
              (scroll.offset + direction * (width + 8)).clamp(0.0, scroll.position.maxScrollExtent);
          final duration = shopMotion(context, 330);
          if (duration == Duration.zero) {
            scroll.jumpTo(target);
          } else {
            scroll.animateTo(target, duration: duration, curve: Curves.easeOutCubic);
          }
        }

        return Column(children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                Expanded(
                    child: AppText('Shopping street',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800))),
                IconButton(
                    tooltip: appStrings(context).shopSearchItems,
                    onPressed: widget.onSearch,
                    icon: const Icon(Icons.search_rounded)),
                IconButton(
                    tooltip: MaterialLocalizations.of(context).previousPageTooltip,
                    onPressed: () => move(-1),
                    icon: const Icon(Icons.chevron_left)),
                IconButton(
                    tooltip: MaterialLocalizations.of(context).nextPageTooltip,
                    onPressed: () => move(1),
                    icon: const Icon(Icons.chevron_right)),
              ])),
          SizedBox(
              height: height,
              child: ListView.separated(
                controller: scroll,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: widget.shops.length,
                separatorBuilder: (_, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final shop = widget.shops[index];
                  return SizedBox(
                      width: width,
                      child: TutorialPointer(
                          active: widget.guide && index == 0,
                          child: Material(
                              color: const Color(0xff25443d),
                              borderRadius: BorderRadius.circular(16),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                  onTap: () => widget.onEnter(shop),
                                  child: Stack(fit: StackFit.expand, children: [
                                    TweenAnimationBuilder<double>(
                                      key: ValueKey(shop),
                                      duration: shopMotion(context, 700),
                                      curve: Curves.easeOutCubic,
                                      tween: Tween(begin: 1.09, end: 1),
                                      builder: (_, zoom, child) =>
                                          Transform.scale(scale: zoom, child: child),
                                      child: Image.asset(shop.image,
                                          fit: BoxFit.cover, alignment: const Alignment(0, .35)),
                                    ),
                                    const DecoratedBox(
                                        decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                          Colors.transparent,
                                          Color(0x07091612),
                                          Color(0xe5091612)
                                        ],
                                                stops: [
                                          0,
                                          .45,
                                          1
                                        ]))),
                                    if (shop == StreetShop.transit ||
                                        shop == StreetShop.dealer ||
                                        shop == StreetShop.hospital)
                                      Positioned(
                                          left: 0,
                                          right: 0,
                                          bottom: 3,
                                          height: 24,
                                          child: ExcludeSemantics(
                                              child: TweenAnimationBuilder<double>(
                                                  duration: shopMotion(context, 1500),
                                                  curve: Curves.easeInOut,
                                                  tween: Tween(begin: -1.7, end: 1.7),
                                                  builder: (_, x, child) => Align(
                                                      alignment: Alignment(x, 0), child: child),
                                                  child: CustomPaint(
                                                      size: const Size(45, 24),
                                                      painter: _TownVehicle(shop))))),
                                    Positioned(
                                        left: 15,
                                        right: 14,
                                        bottom: 12,
                                        child: Row(children: [
                                          Expanded(
                                              child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                Text(shop.title,
                                                    style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 22,
                                                        fontWeight: FontWeight.w900)),
                                                AppText(shop.department,
                                                    style: const TextStyle(color: Colors.white)),
                                              ])),
                                          const Icon(Icons.arrow_forward_rounded,
                                              color: Colors.white),
                                        ])),
                                  ])))));
                },
              )),
        ]);
      });
}

class _TownVehicle extends CustomPainter {
  const _TownVehicle(this.shop);
  final StreetShop shop;

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = const Color(0xff24453e);
    final fill = Paint();
    void box(double x, double y, double w, double h, Color color, double radius) {
      final shape = RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(radius));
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
      canvas.drawRect(const Rect.fromLTWH(5, 12, 7, 2), fill..color = Colors.red);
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
