import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'signup_page.dart';
import './admin/admin_home.dart' show AdminHome, HomePage;

const _bg      = Color(0xFF0A0A14);
const _surface = Color(0xFF12112A);
const _border  = Color(0xFF2A2850);
const _purple  = Color(0xFF6C63FF);
const _purpleD = Color(0xFF4A43CC);
const _pink    = Color(0xFF9C27B0);
const _green   = Color(0xFF00C896);
const _white   = Color(0xFFF0EEFF);
const _w50     = Color(0x80F0EEFF);
const _w30     = Color(0x4DF0EEFF);
const _w12     = Color(0x1FF0EEFF);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  bool _hidePwd = true, _loading = false;
  String? _err, _focused;

  late AnimationController _entryCtrl, _bgCtrl;
  late Animation<double> _logoFade, _cardFade;
  late Animation<Offset> _cardSlide;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent));
    _bgCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
    _entryCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
    _logoFade = CurvedAnimation(parent: _entryCtrl, curve: const Interval(0.0, 0.55));
    _cardFade = CurvedAnimation(parent: _entryCtrl, curve: const Interval(0.32, 1.0));
    _cardSlide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entryCtrl, curve: const Interval(0.32, 1.0, curve: Curves.easeOutCubic)));
    _entryCtrl.forward();
  }

  @override
  void dispose() {
    _user.dispose(); _pass.dispose(); _entryCtrl.dispose(); _bgCtrl.dispose();
    super.dispose();
  }

  void _login() async {
    FocusScope.of(context).unfocus();
    setState(() => _err = null);
    if (_user.text.isEmpty || _pass.text.isEmpty) { setState(() => _err = "Please fill in all fields"); return; }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    if (_user.text == "admin" && _pass.text == "admin123") {
      Navigator.pushReplacement(context, PageRouteBuilder(
        pageBuilder: (_, a, __) => const AdminHome(),
        transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
        transitionDuration: const Duration(milliseconds: 600)));
    } else {
      setState(() { _loading = false; _err = "Invalid username or password"; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _bg,
      resizeToAvoidBottomInset: true,
      body: Stack(children: [

        // Mesh gradient background
        Container(decoration: const BoxDecoration(
          gradient: RadialGradient(center: Alignment(0.0, -0.4), radius: 1.1,
            colors: [Color(0xFF1A1040), _bg]))),

        // Moving orbs
        AnimatedBuilder(animation: _bgCtrl, builder: (_, __) {
          final t = _bgCtrl.value;
          return Stack(children: [
            _Orb(left: size.width * 0.06 + math.sin(t * math.pi * 2) * 22,
                 top: size.height * 0.08 + math.cos(t * math.pi * 2) * 15,
                 color: _purple, size: 200, opacity: 0.10),
            _Orb(right: -20 + math.cos(t * math.pi * 2 * 0.7) * 18,
                 bottom: size.height * 0.25 + math.sin(t * math.pi * 2 * 0.7) * 14,
                 color: _pink, size: 180, opacity: 0.09),
          ]);
        }),

        SafeArea(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(children: [
            const SizedBox(height: 50),

            // ── LOGO HERO
            FadeTransition(opacity: _logoFade, child: Column(children: [
              Hero(tag: 'logo_hero',
                child: Container(width: 74, height: 74,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(colors: [_purple, _pink],
                        begin: Alignment.topLeft, end: Alignment.bottomRight),
                    boxShadow: [
                      BoxShadow(color: _purple.withOpacity(0.5), blurRadius: 24, spreadRadius: 1),
                      BoxShadow(color: _pink.withOpacity(0.2), blurRadius: 46)]),
                  child: const Icon(Icons.fitness_center, color: Colors.white, size: 34))),
              const SizedBox(height: 18),
              Hero(tag: 'title_hero',
                child: Material(color: Colors.transparent,
                  child: ShaderMask(
                    shaderCallback: (b) => const LinearGradient(
                      colors: [Color(0xFFB39DDB), _white, Color(0xFFB39DDB)]).createShader(b),
                    child: const Text('GYM MANAGER',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900,
                          color: Colors.white, letterSpacing: 5))))),
              const SizedBox(height: 6),
              const Text('ELITE MANAGEMENT SYSTEM',
                style: TextStyle(color: _w30, fontSize: 9, letterSpacing: 5, fontWeight: FontWeight.w300)),
            ])),

            const SizedBox(height: 40),

            // ── GLASS CARD
            SlideTransition(position: _cardSlide,
              child: FadeTransition(opacity: _cardFade,
                child: _GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  // Top gradient bar
                  Container(height: 2,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [_purpleD, _purple, _pink, _purple, _purpleD]),
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: [BoxShadow(color: _purple.withOpacity(0.5), blurRadius: 10)])),

                  const SizedBox(height: 24),

                  // Header
                  Row(children: [
                    Container(width: 3, height: 22,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                            colors: [_white, _purple]),
                        borderRadius: BorderRadius.circular(2))),
                    const SizedBox(width: 12),
                    const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('SIGN IN', style: TextStyle(color: _white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      SizedBox(height: 2),
                      Text('Access your admin dashboard', style: TextStyle(color: _w30, fontSize: 12)),
                    ]),
                  ]),

                  const SizedBox(height: 26),

                  // Fields
                  _GlassField(ctrl: _user, label: 'USERNAME', icon: Icons.person_outline,
                    focused: _focused == 'u', onFocus: (v) => setState(() => _focused = v ? 'u' : null)),
                  const SizedBox(height: 14),
                  _GlassField(ctrl: _pass, label: 'PASSWORD', icon: Icons.lock_outline,
                    obscure: _hidePwd, focused: _focused == 'p',
                    onFocus: (v) => setState(() => _focused = v ? 'p' : null),
                    suffix: GestureDetector(
                      onTap: () => setState(() => _hidePwd = !_hidePwd),
                      child: Icon(_hidePwd ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: _w30, size: 18))),

                  if (_err != null) ...[
                    const SizedBox(height: 14),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.08), borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red.withOpacity(0.3))),
                      child: Row(children: [
                        const Icon(Icons.error_outline, color: Color(0xFFFF6B6B), size: 15),
                        const SizedBox(width: 8),
                        Text(_err!, style: const TextStyle(color: Color(0xFFFF6B6B), fontSize: 13))])),
                  ],

                  const SizedBox(height: 28),

                  // LOGIN BUTTON — gradient matching admin home
                  GestureDetector(
                    onTap: _loading ? null : _login,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200), height: 54,
                      decoration: BoxDecoration(
                        gradient: _loading ? null : const LinearGradient(
                          colors: [_purple, _pink],
                          begin: Alignment.centerLeft, end: Alignment.centerRight),
                        color: _loading ? _border : null,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: _loading ? [] : [
                          BoxShadow(color: _purple.withOpacity(0.45), blurRadius: 20, offset: const Offset(0, 6)),
                          BoxShadow(color: _pink.withOpacity(0.15), blurRadius: 30),
                        ]),
                      child: Center(child: _loading
                        ? SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: _purple.withOpacity(0.7)))
                        : const Text('ACCESS DASHBOARD',
                            style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 2))))),

                  const SizedBox(height: 20),

                  // Divider
                  Row(children: [
                    Expanded(child: Container(height: 1, color: _border)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text('OR', style: TextStyle(color: _w30, fontSize: 10, letterSpacing: 2))),
                    Expanded(child: Container(height: 1, color: _border)),
                  ]),

                  const SizedBox(height: 20),

                  // SIGNUP — outlined
                  GestureDetector(
                    onTap: () => Navigator.push(context, PageRouteBuilder(
                      pageBuilder: (_, a, __) => const SignupPage(),
                      transitionsBuilder: (_, a, __, child) => SlideTransition(
                        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                            .animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
                        child: child),
                      transitionDuration: const Duration(milliseconds: 400))),
                    child: Container(height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: _purple.withOpacity(0.4)),
                        color: _purple.withOpacity(0.05)),
                      child: const Center(child: Text('CREATE ACCOUNT',
                          style: TextStyle(color: _purple, fontSize: 13,
                              fontWeight: FontWeight.w600, letterSpacing: 2))))),
                ])))),

            const SizedBox(height: 22),

            // Demo hint
            FadeTransition(opacity: _cardFade,
              child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: _purple.withOpacity(0.05), borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _purple.withOpacity(0.15))),
                child: const Text('Demo  ·  admin / admin123',
                    style: TextStyle(color: _w30, fontSize: 11, letterSpacing: 0.5)))),

            const SizedBox(height: 36),
          ])),
        ),
      ]),
    );
  }
}

// ─── GLASS CARD ────────────────────────────────────────────────
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.04),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: _purple.withOpacity(0.18)),
      boxShadow: [
        BoxShadow(color: _purple.withOpacity(0.06), blurRadius: 40),
        BoxShadow(color: Colors.black.withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 10))]),
    child: child);
}

// ─── GLASS FIELD ───────────────────────────────────────────────
class _GlassField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label; final IconData icon;
  final bool obscure, focused;
  final Widget? suffix; final void Function(bool) onFocus;
  final TextInputType keyboard;
  const _GlassField({required this.ctrl, required this.label, required this.icon,
    required this.focused, required this.onFocus,
    this.obscure = false, this.suffix, this.keyboard = TextInputType.text});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 220),
    decoration: BoxDecoration(
      color: focused ? Colors.white.withOpacity(0.07) : Colors.white.withOpacity(0.03),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: focused ? _purple.withOpacity(0.6) : _border, width: focused ? 1.5 : 1.0),
      boxShadow: focused ? [BoxShadow(color: _purple.withOpacity(0.12), blurRadius: 16)] : []),
    child: Focus(onFocusChange: onFocus,
      child: TextField(controller: ctrl, obscureText: obscure, keyboardType: keyboard,
        style: const TextStyle(color: _white, fontSize: 14, letterSpacing: 0.4),
        cursorColor: _purple,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: focused ? _purple.withOpacity(0.9) : _w30, fontSize: 11, letterSpacing: 2),
          prefixIcon: Icon(icon, color: focused ? _purple.withOpacity(0.8) : _w30, size: 18),
          suffixIcon: suffix != null ? Padding(padding: const EdgeInsets.only(right: 12), child: suffix) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18)))));
}

// ─── HELPERS ───────────────────────────────────────────────────
class _Orb extends StatelessWidget {
  final double? left, top, right, bottom;
  final Color color; final double size, opacity;
  const _Orb({this.left, this.top, this.right, this.bottom,
    required this.color, required this.size, required this.opacity});
  @override
  Widget build(BuildContext context) => Positioned(
    left: left, top: top, right: right, bottom: bottom,
    child: Container(width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color.withOpacity(opacity), Colors.transparent]))));
}