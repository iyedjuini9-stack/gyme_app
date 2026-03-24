import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _bg      = Color(0xFF0A0A14);
const _border  = Color(0xFF2A2850);
const _purple  = Color(0xFF6C63FF);
const _purpleD = Color(0xFF4A43CC);
const _pink    = Color(0xFF9C27B0);
const _green   = Color(0xFF00C896);
const _white   = Color(0xFFF0EEFF);
const _w30     = Color(0x4DF0EEFF);
const _w15     = Color(0x26F0EEFF);

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> with TickerProviderStateMixin {
  final _name    = TextEditingController();
  final _email   = TextEditingController();
  final _pass    = TextEditingController();
  final _confirm = TextEditingController();
  bool _hideP = true, _hideC = true, _loading = false;
  String? _err, _focused;

  late AnimationController _entryCtrl, _bgCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _bgCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
    _entryCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade  = CurvedAnimation(parent: _entryCtrl, curve: Curves.easeIn);
    _slide = Tween<Offset>(begin: const Offset(0.06, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOutCubic));
    _entryCtrl.forward();
  }

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _pass.dispose(); _confirm.dispose();
    _entryCtrl.dispose(); _bgCtrl.dispose();
    super.dispose();
  }

  void _signup() async {
    FocusScope.of(context).unfocus();
    setState(() => _err = null);
    if ([_name, _email, _pass, _confirm].any((c) => c.text.isEmpty)) {
      setState(() => _err = "Please fill in all fields"); return;
    }
    if (_pass.text != _confirm.text) { setState(() => _err = "Passwords do not match"); return; }
    if (_pass.text.length < 6) { setState(() => _err = "Minimum 6 characters"); return; }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Row(children: [
        Icon(Icons.check_circle_outline, color: Colors.white, size: 17),
        SizedBox(width: 10), Text("Account created successfully!"),
      ]),
      backgroundColor: const Color(0xFF1A3A20),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: _green.withOpacity(0.3)))));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: _bg,
      resizeToAvoidBottomInset: true,
      body: Stack(children: [

        Container(decoration: const BoxDecoration(
          gradient: RadialGradient(center: Alignment(0.3, -0.5), radius: 1.1,
            colors: [Color(0xFF1A1040), _bg]))),

        AnimatedBuilder(animation: _bgCtrl, builder: (_, __) {
          final t = _bgCtrl.value;
          return Stack(children: [
            _Orb(right: -10 + math.cos(t * math.pi * 2) * 18,
                 top: size.height * 0.06 + math.sin(t * math.pi * 2) * 14,
                 color: _purple, size: 190, opacity: 0.09),
            _Orb(left: size.width * 0.1 + math.sin(t * math.pi * 2 * 0.8) * 15,
                 bottom: size.height * 0.1 + math.cos(t * math.pi * 2 * 0.8) * 12,
                 color: _pink, size: 160, opacity: 0.08),
          ]);
        }),

        SafeArea(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: FadeTransition(opacity: _fade,
            child: SlideTransition(position: _slide,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 16),

                // Top bar
                Row(children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: _border)),
                      child: const Icon(Icons.arrow_back_ios_new, color: _white, size: 15))),
                  const Spacer(),
                  // Mini logo
                  Container(width: 42, height: 42,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                      gradient: const LinearGradient(colors: [_purple, _pink],
                          begin: Alignment.topLeft, end: Alignment.bottomRight),
                      boxShadow: [BoxShadow(color: _purple.withOpacity(0.4), blurRadius: 14)]),
                    child: const Icon(Icons.fitness_center, color: Colors.white, size: 20)),
                ]),

                const SizedBox(height: 32),

                // Title
                ShaderMask(
                  shaderCallback: (b) => const LinearGradient(
                    colors: [Color(0xFFB39DDB), _white, Color(0xFFD1C4E9)]).createShader(b),
                  child: const Text('Create\nAccount',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900,
                        color: Colors.white, height: 1.1, letterSpacing: 0.5))),
                const SizedBox(height: 8),
                const Text('Join the elite gym community',
                  style: TextStyle(color: _w30, fontSize: 13, letterSpacing: 0.3)),

                const SizedBox(height: 28),

                // GLASS CARD
                _GlassCard(child: Column(children: [
                  Container(height: 2,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [_purpleD, _purple, _pink, _purple, _purpleD]),
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: [BoxShadow(color: _purple.withOpacity(0.5), blurRadius: 10)])),
                  const SizedBox(height: 22),

                  _GlassField(ctrl: _name, label: 'FULL NAME', icon: Icons.person_outline,
                    focused: _focused == 'n', onFocus: (v) => setState(() => _focused = v ? 'n' : null)),
                  const SizedBox(height: 13),
                  _GlassField(ctrl: _email, label: 'EMAIL ADDRESS', icon: Icons.alternate_email,
                    keyboard: TextInputType.emailAddress,
                    focused: _focused == 'e', onFocus: (v) => setState(() => _focused = v ? 'e' : null)),
                  const SizedBox(height: 13),
                  _GlassField(ctrl: _pass, label: 'PASSWORD', icon: Icons.lock_outline,
                    obscure: _hideP, focused: _focused == 'p',
                    onFocus: (v) => setState(() => _focused = v ? 'p' : null),
                    suffix: GestureDetector(
                      onTap: () => setState(() => _hideP = !_hideP),
                      child: Icon(_hideP ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: _w30, size: 17))),
                  const SizedBox(height: 13),
                  _GlassField(ctrl: _confirm, label: 'CONFIRM PASSWORD', icon: Icons.lock_outline,
                    obscure: _hideC, focused: _focused == 'c',
                    onFocus: (v) => setState(() => _focused = v ? 'c' : null),
                    suffix: GestureDetector(
                      onTap: () => setState(() => _hideC = !_hideC),
                      child: Icon(_hideC ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          color: _w30, size: 17))),

                  if (_err != null) ...[
                    const SizedBox(height: 14),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.08), borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red.withOpacity(0.3))),
                      child: Row(children: [
                        const Icon(Icons.error_outline, color: Color(0xFFFF6B6B), size: 15),
                        const SizedBox(width: 8),
                        Expanded(child: Text(_err!, style: const TextStyle(color: Color(0xFFFF6B6B), fontSize: 13)))])),
                  ],

                  const SizedBox(height: 26),

                  // CREATE ACCOUNT BUTTON
                  GestureDetector(
                    onTap: _loading ? null : _signup,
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
                        : const Text('CREATE ACCOUNT',
                            style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 2))))),

                  const SizedBox(height: 18),

                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Center(child: RichText(text: TextSpan(
                      text: 'Already a member?  ',
                      style: const TextStyle(color: _w30, fontSize: 13),
                      children: const [TextSpan(text: 'Sign In',
                        style: TextStyle(color: _purple, fontWeight: FontWeight.bold, letterSpacing: 0.5))])))),
                ])),

                const SizedBox(height: 36),
              ]))))),
      ]),
    );
  }
}

// ─── SHARED ────────────────────────────────────────────────────
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(22, 0, 22, 26),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.04),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: _purple.withOpacity(0.18)),
      boxShadow: [
        BoxShadow(color: _purple.withOpacity(0.06), blurRadius: 40),
        BoxShadow(color: Colors.black.withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 10))]),
    child: child);
}

class _GlassField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label; final IconData icon;
  final bool obscure, focused; final Widget? suffix;
  final void Function(bool) onFocus; final TextInputType keyboard;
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