// Intro animée de lancement, écrite comme une timeline GSAP : chaque élément a son
// départ, sa durée et sa courbe (power, back, expo), les lettres du nom arrivent en
// cascade (stagger), puis l'application se dévoile par un cercle qui s'ouvre depuis
// l'icône. Même fichier dans chaque application FoodEatUp ; seule la configuration change.
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

/// Ce que l'intro affiche pour une application.
class GsapIntroConfig {
  const GsapIntroConfig({
    required this.name,
    required this.tagline,
    required this.accent,
    this.iconAsset = 'assets/intro/app_icon.png',
  });

  /// Nom de l'application, écrit lettre par lettre (ex. « Pointage »).
  final String name;

  /// Phrase d'accroche, celle du FoodEatUp Store.
  final String tagline;

  /// Couleur dominante de l'icône : lueur et particules.
  final Color accent;

  /// Icône du FoodEatUp Store (coins arrondis, 512 px).
  final String iconAsset;
}

/// Courbes de GSAP (mêmes formules que gsap/EasePack).
abstract final class GsapEase {
  static double power2Out(double t) => 1 - math.pow(1 - t, 3).toDouble();
  static double power3Out(double t) => 1 - math.pow(1 - t, 4).toDouble();
  static double power4Out(double t) => 1 - math.pow(1 - t, 5).toDouble();
  static double power2In(double t) => math.pow(t, 3).toDouble();
  static double power3InOut(double t) =>
      t < 0.5 ? 8 * math.pow(t, 4).toDouble() : 1 - math.pow(-2 * t + 2, 4).toDouble() / 2;
  static double expoOut(double t) => t >= 1 ? 1 : 1 - math.pow(2, -10 * t).toDouble();
  static double expoInOut(double t) {
    if (t <= 0) return 0;
    if (t >= 1) return 1;
    return t < 0.5 ? math.pow(2, 20 * t - 10).toDouble() / 2 : (2 - math.pow(2, -20 * t + 10).toDouble()) / 2;
  }

  static double backOut(double t, [double s = 1.7]) {
    final p = t - 1;
    return p * p * ((s + 1) * p + s) + 1;
  }
}

/// Couvre l'application au lancement, joue la timeline (≈ 2,9 s) puis se retire.
/// Un toucher saute directement à la sortie. « Réduire les animations » donne un
/// simple fondu. Coupée sous `flutter test` (tests et captures) ou par [enabled].
class GsapIntro extends StatefulWidget {
  const GsapIntro({super.key, required this.config, required this.child, this.enabled});

  final GsapIntroConfig config;
  final Widget child;

  /// `null` : active partout sauf sous `flutter test`.
  final bool? enabled;

  /// Durée totale de la timeline, en secondes.
  static const double duration = 2.9;

  /// Début de la sortie (dévoilement circulaire), en secondes.
  static const double exitAt = 2.2;

  static bool get _underTest => !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  @override
  State<GsapIntro> createState() => _GsapIntroState();
}

class _GsapIntroState extends State<GsapIntro> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (GsapIntro.duration * 1000).round()),
  );
  late bool _done = !(widget.enabled ?? !GsapIntro._underTest);
  bool _started = false;

  @override
  void initState() {
    super.initState();
    if (_done) return;
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) setState(() => _done = true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_done || _started) return;
    _started = true;
    // Décodage de l'icône lancé tout de suite ; les 180 premières ms (anticipation) lui laissent le temps.
    precacheImage(AssetImage(widget.config.iconAsset), context, onError: (_, _) {});
    // « Réduire les animations » : on passe directement à la sortie (un fondu court).
    if (MediaQuery.maybeOf(context)?.disableAnimations ?? false) {
      _c.value = GsapIntro.exitAt / GsapIntro.duration;
    }
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _skip() {
    final exit = GsapIntro.exitAt / GsapIntro.duration;
    if (_c.value < exit) {
      _c.value = exit;
      _c.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_done) return widget.child;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _skip,
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) => _IntroScene(
              time: _c.value * GsapIntro.duration,
              config: widget.config,
              reduced: MediaQuery.maybeOf(context)?.disableAnimations ?? false,
            ),
          ),
        ),
      ],
    );
  }
}

/// Une image de la timeline à l'instant [time] (secondes).
class _IntroScene extends StatelessWidget {
  const _IntroScene({required this.time, required this.config, required this.reduced});

  final double time;
  final GsapIntroConfig config;

  /// « Réduire les animations » : sortie en fondu, sans cercle.
  final bool reduced;

  static const _night = Color(0xFF0F1A23);
  static const _orange = Color(0xFFFFA500);
  static const _cream = Color(0xFFFCF9E6);

  /// Progression d'un tween : départ [start], durée [dur], courbe [ease].
  double tw(double start, double dur, double Function(double) ease) => ease(((time - start) / dur).clamp(0.0, 1.0));

  static double lerp(double a, double b, double t) => a + (b - a) * t;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final shortest = size.shortestSide;
    // L'écran natif montre l'icône à 96 dp au centre : on part de là.
    const startIcon = 96.0;
    final endIcon = math.min(shortest * 0.34, 148.0);
    final center = Offset(size.width / 2, size.height / 2);

    // 1. Anticipation (power2.in) puis envol de l'icône (back.out).
    final squash = tw(0.0, 0.18, GsapEase.power2In);
    final lift = tw(0.18, 0.62, GsapEase.backOut);
    final iconSize = lerp(lerp(startIcon, startIcon * 0.9, squash), endIcon, lift);
    final iconDy = lerp(0, -math.min(size.height * 0.11, 90.0), lift);
    final iconTurn = lerp(-0.14, 0, tw(0.18, 0.7, GsapEase.backOut)) * (time < 0.18 ? 0 : 1);

    // 2. Lueur d'arrière-plan.
    final glow = tw(0.05, 0.9, GsapEase.power2Out);

    // 3. Reflet qui balaie l'icône.
    final shine = tw(0.72, 0.5, GsapEase.power3InOut);

    // 4. Textes : surtitre, nom lettre à lettre, trait orange, accroche.
    final kicker = tw(0.62, 0.55, GsapEase.power3Out);
    final underline = tw(1.05, 0.6, GsapEase.expoInOut);
    final tagline = tw(1.18, 0.55, GsapEase.power3Out);

    // 5. Sortie : le contenu s'élève, puis un cercle s'ouvre depuis l'icône sur l'application.
    final exitLift = tw(GsapIntro.exitAt, 0.35, GsapEase.power2In);
    final reveal = tw(GsapIntro.exitAt + 0.1, GsapIntro.duration - GsapIntro.exitAt - 0.1, GsapEase.power3InOut);
    final iconCenter = center.translate(0, iconDy);
    final maxR = _farthest(iconCenter, size);

    final textTop = iconCenter.dy + endIcon / 2 + 28;

    final scene = ColoredBox(
      color: _night,
      child: Stack(
        children: [
          // Lueur radiale à la couleur de l'icône.
          Positioned.fill(
            child: Opacity(
              opacity: glow,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, (iconCenter.dy / size.height) * 2 - 1),
                    radius: lerp(0.3, 0.95, glow),
                    colors: [config.accent.withValues(alpha: 0.55), config.accent.withValues(alpha: 0.12), _night],
                    stops: const [0, 0.45, 1],
                  ),
                ),
              ),
            ),
          ),
          // Particules (stagger « from: random »).
          ..._particles(size, iconCenter),
          // Ondes qui partent de l'icône (stagger 0,14 s).
          for (var i = 0; i < 3; i++) _ring(iconCenter, endIcon, tw(0.28 + i * 0.14, 1.1, GsapEase.expoOut)),
          // L'icône.
          Positioned(
            left: iconCenter.dx - iconSize / 2,
            top: iconCenter.dy - iconSize / 2 - exitLift * 24,
            width: iconSize,
            height: iconSize,
            child: Transform.rotate(
              angle: iconTurn,
              child: Transform.scale(
                scale: 1 + exitLift * 0.12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(iconSize * 0.2),
                    boxShadow: [
                      BoxShadow(
                        color: config.accent.withValues(alpha: 0.45 * glow),
                        blurRadius: 36,
                        spreadRadius: -6,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(iconSize * 0.2),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(config.iconAsset, fit: BoxFit.cover, errorBuilder: (_, _, _) => const SizedBox()),
                        if (shine > 0 && shine < 1)
                          FractionalTranslation(
                            translation: Offset(lerp(-1.4, 1.4, shine), 0),
                            child: Transform.rotate(
                              angle: 0.35,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white.withValues(alpha: 0),
                                      Colors.white.withValues(alpha: 0.55),
                                      Colors.white.withValues(alpha: 0),
                                    ],
                                    stops: const [0.35, 0.5, 0.65],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Textes.
          Positioned(
            left: 24,
            right: 24,
            top: textTop - exitLift * 36,
            child: Opacity(
              opacity: 1 - exitLift,
              child: Column(
                children: [
                  Opacity(
                    opacity: kicker,
                    child: Text(
                      'FOODEATUP',
                      style: TextStyle(
                        color: _cream.withValues(alpha: 0.72),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: lerp(10, 4, kicker),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _splitTitle(shortest),
                  const SizedBox(height: 10),
                  Align(
                    child: Container(
                      width: 56 * underline,
                      height: 4,
                      decoration: BoxDecoration(color: _orange, borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Opacity(
                    opacity: tagline,
                    child: Transform.translate(
                      offset: Offset(0, lerp(16, 0, tagline)),
                      child: Text(
                        config.tagline,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        style: TextStyle(color: _cream.withValues(alpha: 0.86), fontSize: 15, height: 1.35),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return Material(
      type: MaterialType.transparency,
      // Une seule annonce pour les lecteurs d'écran (pas de lecture lettre à lettre).
      child: Semantics(
        label: 'FoodEatUp ${config.name}. ${config.tagline}',
        child: ExcludeSemantics(
          child: reveal <= 0
              ? scene
              : reduced
              ? Opacity(opacity: 1 - reveal, child: scene)
              : ClipPath(clipper: _HoleClipper(iconCenter, maxR * reveal), child: scene),
        ),
      ),
    );
  }

  /// Le nom découpé en lettres (comme SplitText) : chaque lettre monte et pivote, 40 ms d'écart.
  Widget _splitTitle(double shortest) {
    final letters = config.name.characters.toList();
    final fontSize = math.min(shortest * 0.11, 44.0);
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < letters.length; i++)
          Builder(
            builder: (_) {
              final p = tw(0.78 + i * 0.04, 0.65, GsapEase.power4Out);
              return Opacity(
                opacity: p,
                child: Transform(
                  alignment: Alignment.bottomCenter,
                  transform: Matrix4.identity()
                    ..translateByDouble(0, lerp(fontSize * 0.8, 0, p), 0, 1)
                    ..rotateZ(lerp(0.22, 0, p)),
                  child: Text(
                    letters[i],
                    style: TextStyle(color: Colors.white, fontSize: fontSize, fontWeight: FontWeight.w800, height: 1.1),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _ring(Offset c, double base, double p) {
    if (p <= 0 || p >= 1) return const SizedBox.shrink();
    final r = base * lerp(0.55, 1.6, p);
    return Positioned(
      left: c.dx - r,
      top: c.dy - r,
      width: r * 2,
      height: r * 2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: config.accent.withValues(alpha: 0.5 * (1 - p)), width: 2),
        ),
      ),
    );
  }

  List<Widget> _particles(Size size, Offset c) {
    final rnd = math.Random(7);
    final out = <Widget>[];
    for (var i = 0; i < 14; i++) {
      final angle = rnd.nextDouble() * math.pi * 2;
      final dist = 90 + rnd.nextDouble() * size.shortestSide * 0.45;
      final delay = 0.3 + rnd.nextDouble() * 0.7;
      final dot = 3.0 + rnd.nextDouble() * 5;
      final color = i.isEven ? config.accent : _orange;
      final p = tw(delay, 1.4, GsapEase.power3Out);
      if (p <= 0) continue;
      final pos = c + Offset(math.cos(angle), math.sin(angle)) * (dist * p);
      out.add(
        Positioned(
          left: pos.dx - dot / 2,
          top: pos.dy - dot / 2,
          width: dot,
          height: dot,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.85 * math.sin(p * math.pi).clamp(0.0, 1.0)),
            ),
          ),
        ),
      );
    }
    return out;
  }

  static double _farthest(Offset c, Size s) => [
    c.distance,
    (c - Offset(s.width, 0)).distance,
    (c - Offset(0, s.height)).distance,
    (c - Offset(s.width, s.height)).distance,
  ].reduce(math.max);
}

/// Masque la scène sauf un disque qui grandit : l'application apparaît dedans.
class _HoleClipper extends CustomClipper<Path> {
  _HoleClipper(this.center, this.radius);

  final Offset center;
  final double radius;

  @override
  Path getClip(Size size) => Path.combine(
    PathOperation.difference,
    Path()..addRect(Offset.zero & size),
    Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
  );

  @override
  bool shouldReclip(_HoleClipper old) => old.radius != radius || old.center != center;
}
