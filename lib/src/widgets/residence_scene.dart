import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';

part 'residence_art.dart';

enum SceneLight {
  day,
  dusk,
  night;

  static SceneLight at(int hour) => hour < 6 || hour >= 20
      ? night
      : hour < 18
          ? day
          : dusk;
}

enum _Lighting { automatic, day, dusk, night }

/// The same catalogue IDs are used in saved, random and practice households.
String sceneAssetId(OwnedAsset asset) {
  if (asset.id == 'tutorial_car') return 'used_compact_car';
  final id = asset.id.replaceFirst(RegExp(r'^starting_'), '');
  return id.replaceFirst(RegExp(r'_(\d+|test|practice)$'), '');
}

typedef SceneView = ({String home, String? car, String? residenceId});

SceneView sceneView(PlayerState p) {
  final residence = p.currentHome;
  final car = p.assets.where((a) => a.type == ProductType.car).lastOrNull;
  return (
    home: residence == null
        ? (p.lacksShelter ? 'unsettled' : 'family')
        : sceneAssetId(residence),
    car: car == null ? null : sceneAssetId(car),
    residenceId: residence?.id,
  );
}

String residenceLabel(BuildContext context, PlayerState p) {
  final s = appStrings(context);
  if (p.currentHome case final home?) return translate(context, home.name);
  return p.lacksShelter
      ? s.homeUnsettled
      : p.isMinor
          ? s.homeFamily
          : s.familyShelter;
}

/// A short breeze plays on arrival. There is no permanent frame loop.
class ResidenceScene extends StatefulWidget {
  const ResidenceScene(
      {super.key,
      required this.player,
      required this.active,
      required this.child});
  final PlayerState player;
  final bool active;
  final Widget child;

  @override
  State<ResidenceScene> createState() => _ResidenceSceneState();
}

class _ResidenceSceneState extends State<ResidenceScene>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _breeze =
      AnimationController(vsync: this, duration: const Duration(seconds: 7));
  late SceneView _view;
  _Lighting _selection = _Lighting.automatic;
  SceneLight _light = SceneLight.at(DateTime.now().hour);
  Timer? _boundary;
  bool _motion = false;
  bool _resumed = true;
  bool get _visible => _resumed && widget.active;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _view = sceneView(widget.player);
    _syncClock();
  }

  void _syncClock() {
    _boundary?.cancel();
    final now = DateTime.now();
    _light = switch (_selection) {
      _Lighting.automatic => SceneLight.at(now.hour),
      _Lighting.day => SceneLight.day,
      _Lighting.dusk => SceneLight.dusk,
      _Lighting.night => SceneLight.night,
    };
    if (!_visible || _selection != _Lighting.automatic) return;
    final next = [6, 18, 20, 30].firstWhere((h) => h > now.hour);
    _boundary =
        Timer(DateTime(now.year, now.month, now.day, next).difference(now), () {
      if (mounted) {
        setState(() {
          _syncClock();
          _play();
        });
      }
    });
  }

  void _play() {
    if (_motion && _visible) {
      _breeze.forward(from: 0);
    } else {
      _breeze.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final enabled = !MediaQuery.disableAnimationsOf(context) &&
        TickerMode.valuesOf(context).enabled;
    if (_motion != enabled) {
      _motion = enabled;
      _play();
    }
  }

  @override
  void didUpdateWidget(ResidenceScene oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) _syncClock();
    // Keep the previous scene while shopping so the move is visible on return.
    final next = sceneView(widget.player);
    final changed = next != _view;
    if (_visible) _view = next;
    if (oldWidget.active != widget.active || changed) _play();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    setState(() {
      _resumed = state == AppLifecycleState.resumed;
      if (_visible) _view = sceneView(widget.player);
      _syncClock();
      _play();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _boundary?.cancel();
    _breeze.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final choices = [s.homeClock, s.homeDay, s.homeDusk, s.homeNight];
    final live = _motion && _visible;
    final car =
        widget.player.assets.where((a) => a.type == ProductType.car).lastOrNull;
    return Stack(children: [
      Positioned.fill(
          child: Semantics(
              image: true,
              label: [
                residenceLabel(context, widget.player),
                if (car != null) translate(context, car.name)
              ].join(', '),
              child: ClipRect(
                  child: TickerMode(
                      enabled: live,
                      child: AnimatedSwitcher(
                        key: ValueKey(_motion),
                        duration: _motion
                            ? const Duration(milliseconds: 650)
                            : Duration.zero,
                        switchInCurve: Curves.easeOutCubic,
                        transitionBuilder: (child, animation) => FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                                position: Tween<Offset>(
                                        begin: const Offset(.08, 0),
                                        end: Offset.zero)
                                    .animate(animation),
                                child: child)),
                        child: Stack(
                            key: ValueKey((_view, _light)),
                            fit: StackFit.expand,
                            children: [
                              RepaintBoundary(
                                  child: CustomPaint(
                                      painter:
                                          _Sky(_light, live ? _breeze : null))),
                              RepaintBoundary(
                                  child: CustomPaint(
                                      painter: _Street(_view, _light))),
                            ]),
                      ))))),
      Positioned.fill(
          child: IgnorePointer(
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
        _light == SceneLight.night
            ? const Color(0xff132e49)
            : const Color(0xff07483e),
        _light == SceneLight.night
            ? const Color(0xf01e3a57)
            : const Color(0xf0095b50),
        const Color(0x00095953),
      ], stops: const [
        0,
        .465,
        .64
      ]))))),
      widget.child,
      Positioned(
          right: 4,
          top: 3,
          child: PopupMenuButton<_Lighting>(
            key: const ValueKey('scene-lighting'),
            tooltip: s.homeLight,
            icon: CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xdc123c48),
                child: Icon(
                    switch (_light) {
                      SceneLight.day => Icons.wb_sunny_rounded,
                      SceneLight.dusk => Icons.wb_twilight_rounded,
                      SceneLight.night => Icons.nightlight_round,
                    },
                    size: 18,
                    color: const Color(0xffffe39a))),
            initialValue: _selection,
            onSelected: (selection) => setState(() {
              _selection = selection;
              _syncClock();
              _play();
            }),
            itemBuilder: (_) => [
              for (final option in _Lighting.values)
                CheckedPopupMenuItem(
                    value: option,
                    checked: _selection == option,
                    child: Text(choices[option.index]))
            ],
          )),
    ]);
  }
}
