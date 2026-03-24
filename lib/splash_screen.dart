import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_page.dart';

// ══════════════════════════════════════════
//  PALETTE — matches AdminHome exactly
// ══════════════════════════════════════════
const _bg       = Color(0xFF0A0A14);
const _purple   = Color(0xFF6C63FF);
const _purpleD  = Color(0xFF4A43CC);
const _pink     = Color(0xFF9C27B0);
const _green    = Color(0xFF00C896);
const _white    = Color(0xFFF0EEFF);
const _white40  = Color(0x66F0EEFF);
const _white15  = Color(0x26F0EEFF);
const _white08  = Color(0x14F0EEFF);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  late AnimationController _rotCtrl;   // slow rotation
  late AnimationController _pulseCtrl; // center glow pulse
  late AnimationController _revCtrl;   // staggered reveal
  late AnimationController _floatCtrl; // floating particles

  late Animation<double> _logoScale, _logoFade;
  late Animation<double> _titleFade;
  late Animation<Offset>  _titleSlide;
  late Animation<double> _subFade, _lineFade, _lineW;
  late Animation<double> _pulseA;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _rotCtrl   = AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat();
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..repeat(reverse: true);
    _floatCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
    _revCtrl   = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

    _pulseA    = Tween<double>(begin: 0.7, end: 1.0).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _revCtrl, curve: const Interval(0.0, 0.5, curve: Curves.elasticOut)));
    _logoFade  = CurvedAnimation(parent: _revCtrl, curve: const Interval(0.0, 0.3));
    _titleFade = CurvedAnimation(parent: _revCtrl, curve: const Interval(0.4, 0.75));
    _titleSlide= Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _revCtrl, curve: const Interval(0.38, 0.82, curve: Curves.easeOutCubic)));
    _subFade   = CurvedAnimation(parent: _revCtrl, curve: const Interval(0.6, 0.9));
    _lineFade  = CurvedAnimation(parent: _revCtrl, curve: const Interval(0.7, 1.0));
    _lineW     = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _revCtrl, curve: const Interval(0.7, 1.0, curve: Curves.easeOut)));

    Future.delayed(const Duration(milliseconds: 200), () { if (mounted) _revCtrl.forward(); });
    Timer(const Duration(milliseconds: 4000), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, _PurpleRoute());
    });
  }

  @override
  void dispose() {
    _rotCtrl.dispose(); _pulseCtrl.dispose();
    _floatCtrl.dispose(); _revCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(children: [

        // Background gradient mesh
        Container(decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.0, -0.3),
            radius: 1.2,
            colors: [Color(0xFF1A1040), _bg],
          ))),

        // Floating orbs
        AnimatedBuilder(animation: _floatCtrl, builder: (_, __) {
          final t = _floatCtrl.value;
          return Stack(children: [
            _orb(size.width * 0.08 + math.sin(t * math.pi * 2) * 30,
                 size.height * 0.12 + math.cos(t * math.pi * 2) * 20,
                 _purple.withOpacity(0.12), 180),
            _orb(size.width * 0.7 + math.cos(t * math.pi * 2 * 0.8) * 25,
                 size.height * 0.72 + math.sin(t * math.pi * 2 * 0.8) * 18,
                 _pink.withOpacity(0.10), 160),
            _orb(size.width * 0.5, size.height * 0.5, _purple.withOpacity(0.06), 260),
          ]);
        }),

        // Floating particles
        AnimatedBuilder(animation: _floatCtrl, builder: (_, __) =>
          CustomPaint(size: size, painter: _ParticlePainter(_floatCtrl.value))),

        // Center content
        Center(child: Column(mainAxisSize: MainAxisSize.min, children: [

          // Animated rings + logo
          ScaleTransition(scale: _logoScale,
            child: FadeTransition(opacity: _logoFade,
              child: AnimatedBuilder(animation: _rotCtrl, builder: (_, __) =>
                SizedBox(width: 210, height: 210,
                  child: Stack(alignment: Alignment.center, children: [

                    // Outer ring dashed
                    Transform.rotate(angle: _rotCtrl.value * math.pi * 2,
                      child: CustomPaint(size: const Size(210, 210),
                          painter: _DashRingPainter(100, _purple.withOpacity(0.25), 2.0))),

                    // Middle ring
                    Transform.rotate(angle: -_rotCtrl.value * math.pi * 2 * 1.3,
                      child: CustomPaint(size: const Size(162, 162),
                          painter: _DashRingPainter(75, _pink.withOpacity(0.22), 1.5))),

                    // Inner ring solid thin
                    Transform.rotate(angle: _rotCtrl.value * math.pi * 2 * 0.6,
                      child: CustomPaint(size: const Size(124, 124),
                          painter: _DashRingPainter(56, _green.withOpacity(0.18), 1.0))),

                    // Pulse glow
                    ScaleTransition(scale: _pulseA,
                      child: Container(width: 100, height: 100,
                        decoration: BoxDecoration(shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            _purple.withOpacity(0.18), Colors.transparent])))),

                    // Logo circle — Hero tag
                    Hero(tag: 'logo_hero',
                      child: Container(width: 82, height: 82,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [_purple, _pink],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                          boxShadow: [
                            BoxShadow(color: _purple.withOpacity(0.55), blurRadius: 28, spreadRadius: 2),
                            BoxShadow(color: _pink.withOpacity(0.25), blurRadius: 50),
                          ]),
                        child: const Icon(Icons.fitness_center, color: Colors.white, size: 38))),
                  ]))))),

          const SizedBox(height: 42),

          // Title — Hero tag
          SlideTransition(position: _titleSlide,
            child: FadeTransition(opacity: _titleFade,
              child: Hero(tag: 'title_hero',
                child: Material(color: Colors.transparent,
                  child: ShaderMask(
                    shaderCallback: (b) => const LinearGradient(
                      colors: [Color(0xFFB39DDB), _white, Color(0xFFB39DDB)],
                      stops: [0.0, 0.5, 1.0]).createShader(b),
                    child: const Text('GYM MANAGER',
                      style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900,
                          color: Colors.white, letterSpacing: 6))))))),

          const SizedBox(height: 14),

          // Line + subtitle
          FadeTransition(opacity: _lineFade, child: Column(children: [
            AnimatedBuilder(animation: _lineW, builder: (_, __) =>
              SizedBox(width: 200 * _lineW.value,
                child: ShaderMask(
                  shaderCallback: (b) => const LinearGradient(
                    colors: [Colors.transparent, _purple, _pink, _purple, Colors.transparent]).createShader(b),
                  child: Container(height: 1.5, color: Colors.white)))),
            const SizedBox(height: 10),
            FadeTransition(opacity: _subFade,
              child: const Text('ELITE MANAGEMENT SYSTEM',
                style: TextStyle(color: _white40, fontSize: 10, letterSpacing: 5, fontWeight: FontWeight.w300))),
          ])),

          const SizedBox(height: 70),

          FadeTransition(opacity: _lineFade, child: const _PurpleLoader()),
        ])),

        // Version
        Positioned(bottom: 36, left: 0, right: 0,
          child: FadeTransition(opacity: _lineFade,
            child: const Text('v2.0.0', textAlign: TextAlign.center,
              style: TextStyle(color: _white15, fontSize: 11, letterSpacing: 3)))),
      ]),
    );
  }

  Widget _orb(double x, double y, Color color, double size) => Positioned(
    left: x - size / 2, top: y - size / 2,
    child: Container(width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]))));
}

// ─── PAINTERS ──────────────────────────────────────────────────

class _DashRingPainter extends CustomPainter {
  final double r; final Color color; final double stroke;
  _DashRingPainter(this.r, this.color, this.stroke);
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2;
    final paint = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = stroke;
    const n = 18;
    for (int i = 0; i < n; i++) {
      final a = i / n * math.pi * 2;
      canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r),
          a, math.pi * 2 / n * 0.5, false, paint);
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

class _ParticlePainter extends CustomPainter {
  final double t;
  static final _rng = math.Random(99);
  static final _pts = List.generate(30, (i) => [
    _rng.nextDouble(), _rng.nextDouble(),
    _rng.nextDouble() * 0.5 + 0.2,
    _rng.nextDouble() * math.pi * 2,
  ]);
  _ParticlePainter(this.t);
  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _pts) {
      final y = ((p[1] - t * p[2] * 0.06) % 1.0) * size.height;
      final op = (math.sin(t * math.pi * 2 + p[3]) * 0.5 + 0.5) * 0.28;
      canvas.drawCircle(Offset(p[0] * size.width, y), 1.3,
          Paint()..color = _purple.withOpacity(op));
    }
  }
  @override
  bool shouldRepaint(_ParticlePainter o) => o.t != t;
}

// ─── PURPLE LOADER ─────────────────────────────────────────────

class _PurpleLoader extends StatefulWidget {
  const _PurpleLoader();
  @override
  State<_PurpleLoader> createState() => _PurpleLoaderState();
}
class _PurpleLoaderState extends State<_PurpleLoader> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  @override
  void initState() { super.initState(); _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat(); }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c, builder: (_, __) => SizedBox(width: 130, child: Column(children: [
      Stack(children: [
        Container(height: 2, width: 130, decoration: BoxDecoration(
          color: _purple.withOpacity(0.12), borderRadius: BorderRadius.circular(1))),
        Container(height: 2, width: 130 * _c.value,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [_purpleD, _purple, Color(0xFFB39DDB)]),
            borderRadius: BorderRadius.circular(1),
            boxShadow: [BoxShadow(color: _purple.withOpacity(0.6), blurRadius: 8)])),
      ]),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) {
        final v = (math.sin((_c.value + i * 0.33) * math.pi * 2) * 0.5 + 0.5);
        return Container(margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 5, height: 5,
          decoration: BoxDecoration(shape: BoxShape.circle,
            color: _purple.withOpacity(0.15 + v * 0.75),
            boxShadow: [BoxShadow(color: _purple.withOpacity(v * 0.5), blurRadius: 6)]));
      })),
    ])));
}

// ─── TRANSITION ────────────────────────────────────────────────

class _PurpleRoute extends PageRouteBuilder {
  _PurpleRoute() : super(
    pageBuilder: (_, __, ___) => const LoginPage(),
    transitionDuration: const Duration(milliseconds: 900),
    transitionsBuilder: (_, anim, __, child) {
      final slide = Tween<Offset>(begin: const Offset(0, 1.0), end: Offset.zero)
          .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
      final fade = CurvedAnimation(parent: anim, curve: const Interval(0.1, 1.0));
      return SlideTransition(position: slide, child: FadeTransition(opacity: fade, child: child));
    });
}