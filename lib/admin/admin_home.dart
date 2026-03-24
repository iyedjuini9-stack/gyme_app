import 'package:flutter/material.dart';
import 'NotificationsPage.dart';
import 'live_gym.dart';
import 'community_page.dart';
import 'ShopPage.dart';
import 'FinancePage.dart';
import 'profile_page.dart';
import 'settings_page.dart';
import 'members_page.dart';
import 'coaches_page.dart';
import 'subscriptions_page.dart';
import 'reports_page.dart';
import '../login_page.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  int _currentIndex = 2;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void openDrawer() => _scaffoldKey.currentState?.openDrawer();

  List<Widget> get _pages => [
    const LiveGymPage(),
    const CommunityPage(),
    DashboardPage(scaffoldKey: _scaffoldKey),
    const ShopPage(),
    const FinancePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xfff5f6fa),
      drawer: const _AdminDrawer(),
      body: _pages[_currentIndex],
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ─── DRAWER ────────────────────────────────────────────────
class _AdminDrawer extends StatelessWidget {
  const _AdminDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(children: [
        // Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 56, 20, 28),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(topRight: Radius.circular(28)),
          ),
          child: Row(children: [
            Container(
              width: 58, height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.25),
                border: Border.all(color: Colors.white, width: 2.5),
              ),
              child: const Center(
                child: Text("A", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Admin GYM", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("Admin", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
              ),
            ])),
          ]),
        ),

        Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(children: [
            const SizedBox(height: 12),
            _DrawerItem(icon: Icons.person_outline, title: "Profile", subtitle: "View & edit your info", color: const Color(0xFF6C63FF),
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage())); }),
            const SizedBox(height: 6),
            _DrawerItem(icon: Icons.people_alt_outlined, title: "Members", subtitle: "245 registered members", color: const Color(0xFF00C896),
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const MembersPage())); }),
            const SizedBox(height: 6),
            _DrawerItem(icon: Icons.sports_outlined, title: "Coaches", subtitle: "4 active coaches", color: const Color(0xFFF7931E),
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const CoachesPage())); }),
            const SizedBox(height: 6),
            _DrawerItem(icon: Icons.receipt_long_outlined, title: "Subscriptions", subtitle: "Plans & renewals", color: const Color(0xFFE91E8C),
                badge: "3 exp",
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionsPage())); }),
            const SizedBox(height: 6),
            _DrawerItem(icon: Icons.analytics_outlined, title: "Reports", subtitle: "Stats & analytics", color: const Color(0xFF9C27B0),
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsPage())); }),
            const SizedBox(height: 6),
            _DrawerItem(icon: Icons.settings_outlined, title: "Settings", subtitle: "App & gym preferences", color: Colors.blueGrey,
                onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())); }),

            const Spacer(),
            Divider(color: Colors.grey.shade100),
            const SizedBox(height: 6),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.info_outline, color: Colors.grey, size: 17),
                ),
                const SizedBox(width: 12),
                Text("GYM Admin v1.0.0", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 8),

            GestureDetector(
              onTap: () { Navigator.pop(context); _showLogout(context); },
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.red.shade100),
                ),
                child: Row(children: [
                  Icon(Icons.logout_rounded, color: Colors.red.shade400, size: 20),
                  const SizedBox(width: 12),
                  Text("Logout", style: TextStyle(color: Colors.red.shade500, fontWeight: FontWeight.bold, fontSize: 14)),
                  const Spacer(),
                  Icon(Icons.arrow_forward_ios, color: Colors.red.shade200, size: 13),
                ]),
              ),
            ),
          ]),
        )),
      ]),
    );
  }

  void _showLogout(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel", style: TextStyle(color: Colors.grey.shade500)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (r) => false);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent, foregroundColor: Colors.white,
            elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    ));
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final String? badge;
  final VoidCallback onTap;
  const _DrawerItem({required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap, this.badge});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
          ])),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(20)),
              child: Text(badge!, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          else
            Icon(Icons.arrow_forward_ios, size: 13, color: Colors.grey.shade300),
        ]),
      ),
    );
  }
}

// ─── BOTTOM NAV ─────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.videocam_outlined,  'active': Icons.videocam,  'label': 'Live'},
      {'icon': Icons.people_outline,     'active': Icons.people,    'label': 'Community'},
      {'icon': Icons.home_outlined,      'active': Icons.home,      'label': 'Home'},
      {'icon': Icons.store_outlined,     'active': Icons.store,     'label': 'Shop'},
      {'icon': Icons.bar_chart_outlined, 'active': Icons.bar_chart, 'label': 'Finance'},
    ];
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Row(children: List.generate(items.length, (i) {
        final isCenter = i == 2;
        final isSel = currentIndex == i;
        if (isCenter) {
          return Expanded(child: GestureDetector(
            onTap: () => onTap(i),
            behavior: HitTestBehavior.opaque,
            child: Center(child: Transform.translate(
              offset: const Offset(0, -10),
              child: Container(
                width: 58, height: 58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.45), blurRadius: 14, offset: const Offset(0, 5))],
                ),
                child: Icon(isSel ? items[i]['active'] as IconData : items[i]['icon'] as IconData, color: Colors.white, size: 27),
              ),
            )),
          ));
        }
        return Expanded(child: GestureDetector(
          onTap: () => onTap(i),
          behavior: HitTestBehavior.opaque,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(
              isSel ? items[i]['active'] as IconData : items[i]['icon'] as IconData,
              color: isSel ? const Color(0xFF6C63FF) : Colors.grey.shade400, size: 22,
            ),
            const SizedBox(height: 4),
            Text(items[i]['label'] as String, style: TextStyle(
              fontSize: 10,
              color: isSel ? const Color(0xFF6C63FF) : Colors.grey.shade400,
              fontWeight: isSel ? FontWeight.w600 : FontWeight.normal,
            )),
          ]),
        ));
      })),
    );
  }
}

// ─── DASHBOARD PAGE ──────────────────────────────────────────
class DashboardPage extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const DashboardPage({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Header(scaffoldKey: scaffoldKey), const SizedBox(height: 22),
        const _StatCards(),               const SizedBox(height: 26),
        const _GymActivity(),             const SizedBox(height: 26),
        const _Schedule(),                const SizedBox(height: 26),
        const _QuickAccess(),             const SizedBox(height: 16),
      ]),
    ));
  }
}

// ─── HEADER ──────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _Header({required this.scaffoldKey});

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return "Good Morning";
    if (h < 18) return "Good Afternoon";
    return "Good Evening";
  }

  String get _date {
    final n = DateTime.now();
    const mo = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
    const d  = ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
    return "${d[n.weekday-1]}, ${n.day} ${mo[n.month-1]} ${n.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 6))],
      ),
      child: Row(children: [
        // Hamburger
        GestureDetector(
          onTap: () => scaffoldKey.currentState?.openDrawer(),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            _line(full: true),  const SizedBox(height: 5),
            _line(full: false), const SizedBox(height: 5),
            _line(full: true),
          ]),
        ),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_greeting, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13)),
          const Text("Admin 👋", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(_date, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
        ])),

        // 🔔 Notification Icon → NotificationsPage
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsPage())),
          child: Stack(children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
            ),
            Positioned(top: 6, right: 6, child: Container(
              width: 10, height: 10,
              decoration: BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
            )),
          ]),
        ),
      ]),
    );
  }

  Widget _line({required bool full}) => Container(
    width: full ? 22.0 : 14.0, height: 2.5,
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2)),
  );
}

// ─── STAT CARDS ──────────────────────────────────────────────
class _StatCards extends StatelessWidget {
  const _StatCards();

  @override
  Widget build(BuildContext context) {
    return const Column(children: [
      Row(children: [
        Expanded(child: _Stat(title: "Members",    value: "245", trend: "+12%", up: true,  icon: Icons.people_alt,    color: Color(0xFF6C63FF))),
        SizedBox(width: 12),
        Expanded(child: _Stat(title: "Active Now", value: "58",  trend: "+5%",  up: true,  icon: Icons.flash_on,      color: Color(0xFF00C896))),
      ]),
      SizedBox(height: 12),
      Row(children: [
        Expanded(child: _Stat(title: "Revenue",    value: "12K", trend: "+8%",  up: true,  icon: Icons.attach_money,  color: Color(0xFFF7931E))),
        SizedBox(width: 12),
        Expanded(child: _Stat(title: "Coaches",    value: "7",   trend: "-1",   up: false, icon: Icons.fitness_center,color: Color(0xFFE91E8C))),
      ]),
    ]);
  }
}

class _Stat extends StatelessWidget {
  final String title, value, trend;
  final bool up;
  final IconData icon;
  final Color color;
  const _Stat({required this.title, required this.value, required this.trend, required this.up, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 12),
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: up ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(children: [
              Icon(up ? Icons.trending_up : Icons.trending_down, size: 11, color: up ? Colors.green : Colors.red),
              const SizedBox(width: 2),
              Text(trend, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: up ? Colors.green : Colors.red)),
            ]),
          ),
        ]),
      ]),
    );
  }
}

// ─── GYM ACTIVITY ────────────────────────────────────────────
class _GymActivity extends StatefulWidget {
  const _GymActivity();
  @override
  State<_GymActivity> createState() => _GymActivityState();
}

class _GymActivityState extends State<_GymActivity> {
  String _selected = "Week";

  final _data = {
    "Week": {
      "vals":   [0.45, 0.60, 0.52, 0.75, 0.58, 0.80, 0.65],
      "labels": ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"],
      "real":   [45, 60, 52, 75, 58, 80, 65],
      "max":    100,
    },
    "Month": {
      "vals":   [0.71, 0.91, 0.84, 1.0],
      "labels": ["Week 1","Week 2","Week 3","Week 4"],
      "real":   [320, 410, 380, 450],
      "max":    450,
    },
    "Year": {
      "vals":   [0.61, 0.66, 0.56, 0.79, 0.71, 0.89, 0.84, 0.94, 0.75, 0.70, 0.82, 1.0],
      "labels": ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],
      "real":   [850, 920, 780, 1100, 990, 1250, 1180, 1320, 1050, 980, 1150, 1400],
      "max":    1400,
    },
  };

  @override
  Widget build(BuildContext context) {
    final current = _data[_selected]!;
    final vals   = current["vals"]   as List<double>;
    final labels = current["labels"] as List<String>;
    final real   = current["real"]   as List<int>;
    final max    = current["max"]    as int;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text("Gym Activity", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(children: [
          // Header + Filter Button
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Visitors", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            GestureDetector(
              onTap: () => _showPeriodPicker(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.3)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(_selected, style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF6C63FF), size: 16),
                ]),
              ),
            ),
          ]),
          const SizedBox(height: 16),

          // Chart
          SizedBox(
            height: 130,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
              child: CustomPaint(
                key: ValueKey(_selected),
                painter: _ActivityPainter(vals: vals, realVals: real, maxVal: max.toDouble()),
                child: Container(),
              ),
            ),
          ),
          const SizedBox(height: 6),

          // X-axis labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: labels.map((d) => Text(d, style: TextStyle(fontSize: 9, color: Colors.grey.shade400))).toList(),
          ),
        ]),
      ),
    ]);
  }

  void _showPeriodPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          const Text("Select Period", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          ...["Week", "Month", "Year"].map((period) {
            final isSelected = _selected == period;
            return GestureDetector(
              onTap: () { setState(() => _selected = period); Navigator.pop(context); },
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6C63FF).withOpacity(0.08) : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: isSelected ? const Color(0xFF6C63FF).withOpacity(0.4) : Colors.transparent),
                ),
                child: Row(children: [
                  Icon(
                    period == "Week" ? Icons.view_week_outlined : period == "Month" ? Icons.calendar_month_outlined : Icons.calendar_today_outlined,
                    color: isSelected ? const Color(0xFF6C63FF) : Colors.grey.shade400, size: 20,
                  ),
                  const SizedBox(width: 14),
                  Text(period, style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? const Color(0xFF6C63FF) : Colors.grey.shade700,
                    fontSize: 15,
                  )),
                  const Spacer(),
                  if (isSelected) const Icon(Icons.check_circle_rounded, color: Color(0xFF6C63FF), size: 20),
                ]),
              ),
            );
          }),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }
}

class _ActivityPainter extends CustomPainter {
  final List<double> vals;
  final List<int> realVals;
  final double maxVal;
  const _ActivityPainter({required this.vals, required this.realVals, required this.maxVal});

  @override
  void paint(Canvas canvas, Size size) {
    const color = Color(0xFF6C63FF);
    const leftPadding = 36.0;
    const topPadding  = 16.0;
    final chartWidth  = size.width - leftPadding;
    final chartHeight = size.height - topPadding - 8;

    final axisPaint = Paint()..color = const Color(0xFFEEEEEE)..strokeWidth = 1;
    final axisStyle = TextStyle(color: Colors.grey.shade400, fontSize: 9, fontWeight: FontWeight.w500);

    for (int i = 0; i <= 4; i++) {
      final value = (maxVal / 4 * i).round();
      final y = topPadding + chartHeight * (1 - i / 4);
      canvas.drawLine(Offset(leftPadding, y), Offset(size.width, y), axisPaint);
      final tp = TextPainter(text: TextSpan(text: "$value", style: axisStyle), textDirection: TextDirection.ltr)..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    List<Offset> points = [];
    for (int i = 0; i < vals.length; i++) {
      final x = leftPadding + i * chartWidth / (vals.length - 1);
      final y = topPadding + chartHeight * (1 - vals[i]);
      points.add(Offset(x, y));
    }

    // Fill
    final fillPath = Path()..moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      final prev = points[i - 1]; final curr = points[i];
      fillPath.cubicTo((prev.dx + curr.dx) / 2, prev.dy, (prev.dx + curr.dx) / 2, curr.dy, curr.dx, curr.dy);
    }
    fillPath..lineTo(points.last.dx, topPadding + chartHeight)..lineTo(points.first.dx, topPadding + chartHeight)..close();
    canvas.drawPath(fillPath, Paint()..color = color.withOpacity(0.12)..style = PaintingStyle.fill);

    // Line
    final linePath = Path()..moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      final prev = points[i - 1]; final curr = points[i];
      linePath.cubicTo((prev.dx + curr.dx) / 2, prev.dy, (prev.dx + curr.dx) / 2, curr.dy, curr.dx, curr.dy);
    }
    canvas.drawPath(linePath, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 2.5..strokeCap = StrokeCap.round);

    // Dots + Badges
    for (int i = 0; i < points.length; i++) {
      final p = points[i];
      canvas.drawCircle(p, 5, Paint()..color = Colors.white);
      canvas.drawCircle(p, 5, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 2);

      final label = "${realVals[i]}";
      final tp = TextPainter(
        text: TextSpan(text: label, style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 9, fontWeight: FontWeight.bold)),
        textDirection: TextDirection.ltr,
      )..layout();
      final badgeRect = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(p.dx, p.dy - 14), width: tp.width + 8, height: 14),
        const Radius.circular(4),
      );
      canvas.drawRRect(badgeRect, Paint()..color = color.withOpacity(0.12));
      tp.paint(canvas, Offset(p.dx - tp.width / 2, p.dy - 14 - tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant _ActivityPainter old) => old.vals != vals || old.maxVal != maxVal;
}

// ─── TODAY'S SCHEDULE ────────────────────────────────────────
class _ScheduleSession {
  String time, title, coach, spots, date;
  Color color;
  _ScheduleSession({required this.time, required this.title, required this.coach, required this.spots, required this.date, required this.color});
}

class _Schedule extends StatefulWidget {
  const _Schedule();
  @override
  State<_Schedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<_Schedule> {
  final List<_ScheduleSession> _sessions = [
    _ScheduleSession(time: "08:00", title: "Morning Yoga",     coach: "Coach Mariem", spots: "12/15", date: "Today", color: const Color(0xFF6C63FF)),
    _ScheduleSession(time: "10:30", title: "HIIT Training",    coach: "Coach Hamza",  spots: "8/10",  date: "Today", color: const Color(0xFFE91E8C)),
    _ScheduleSession(time: "18:00", title: "Cardio Blast",     coach: "Coach Ali",    spots: "5/15",  date: "Today", color: const Color(0xFFF7931E)),
    _ScheduleSession(time: "20:00", title: "Strength & Power", coach: "Coach Nader",  spots: "10/12", date: "Today", color: const Color(0xFF00C896)),
  ];

  final List<Color> _colorOptions = const [
    Color(0xFF6C63FF), Color(0xFFE91E8C), Color(0xFFF7931E),
    Color(0xFF00C896), Color(0xFF2196F3), Color(0xFFFF5722),
  ];

  void _openForm({_ScheduleSession? session, int? index}) {
    final isEdit    = session != null;
    final timeCtrl  = TextEditingController(text: isEdit ? session.time  : "");
    final titleCtrl = TextEditingController(text: isEdit ? session.title : "");
    final coachCtrl = TextEditingController(text: isEdit ? session.coach : "");
    final spotsCtrl = TextEditingController(text: isEdit ? session.spots : "");
    final dateCtrl  = TextEditingController(text: isEdit ? session.date  : "");
    Color pickedColor = isEdit ? session.color : _colorOptions[0];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Center(child: Container(width: 40, height: 4,
                    decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(2)))),
                const SizedBox(height: 20),
                Row(children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(isEdit ? Icons.edit_rounded : Icons.add_rounded, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(isEdit ? "Edit Session" : "New Session",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 24),
                _buildField(controller: titleCtrl, label: "Session Title", hint: "e.g. Morning Yoga", icon: Icons.fitness_center_outlined),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(child: _buildField(
                    controller: timeCtrl, label: "Time", hint: "08:00", icon: Icons.access_time_rounded,
                    onTap: () async {
                      final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                      if (picked != null) { timeCtrl.text = picked.format(context); setModal(() {}); }
                    },
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _buildField(
                    controller: dateCtrl, label: "Date", hint: "Today", icon: Icons.calendar_today_outlined,
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context, initialDate: DateTime.now(),
                        firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
                        dateCtrl.text = "${picked.day} ${months[picked.month - 1]} ${picked.year}";
                        setModal(() {});
                      }
                    },
                  )),
                ]),
                const SizedBox(height: 14),
                _buildField(controller: coachCtrl, label: "Coach", hint: "e.g. Coach Mariem", icon: Icons.sports_outlined),
                const SizedBox(height: 14),
                _buildField(controller: spotsCtrl, label: "Spots", hint: "e.g. 12/15", icon: Icons.people_outline),
                const SizedBox(height: 20),

                const Text("Session Color", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
                const SizedBox(height: 10),
                Row(children: _colorOptions.map((c) {
                  final isSel = pickedColor == c;
                  return GestureDetector(
                    onTap: () => setModal(() => pickedColor = c),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 10),
                      width: isSel ? 36 : 30, height: isSel ? 36 : 30,
                      decoration: BoxDecoration(
                        color: c, shape: BoxShape.circle,
                        border: isSel ? Border.all(color: Colors.white, width: 3) : null,
                        boxShadow: isSel ? [BoxShadow(color: c.withOpacity(0.5), blurRadius: 8)] : null,
                      ),
                      child: isSel ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                    ),
                  );
                }).toList()),
                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (titleCtrl.text.isEmpty || timeCtrl.text.isEmpty) return;
                      final newSession = _ScheduleSession(
                        time: timeCtrl.text, title: titleCtrl.text,
                        coach: coachCtrl.text, spots: spotsCtrl.text,
                        date: dateCtrl.text.isEmpty ? "Today" : dateCtrl.text,
                        color: pickedColor,
                      );
                      setState(() {
                        if (isEdit && index != null) _sessions[index] = newSession;
                        else _sessions.add(newSession);
                      });
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16), elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(isEdit ? "Save Changes" : "Add Session",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 64, height: 64,
              decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
              child: Icon(Icons.delete_outline_rounded, color: Colors.red.shade400, size: 32),
            ),
            const SizedBox(height: 16),
            const Text("Delete Session", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              "Are you sure you want to delete\n\"${_sessions[index].title}\"?",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  side: BorderSide(color: Colors.grey.shade200),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text("Cancel", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () { setState(() => _sessions.removeAt(index)); Navigator.pop(context); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13), elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Delete", style: TextStyle(fontWeight: FontWeight.bold)),
              )),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label, required String hint, required IconData icon,
    VoidCallback? onTap,
  }) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
      const SizedBox(height: 6),
      GestureDetector(
        onTap: onTap,
        child: AbsorbPointer(
          absorbing: onTap != null,
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
              prefixIcon: Icon(icon, size: 18, color: const Color(0xFF6C63FF)),
              filled: true, fillColor: Colors.grey.shade50,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            ),
          ),
        ),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text("Today's Schedule", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        GestureDetector(
          onTap: () => _openForm(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.add_rounded, color: Colors.white, size: 16),
              SizedBox(width: 4),
              Text("Add", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ]),
          ),
        ),
      ]),
      const SizedBox(height: 14),

      ..._sessions.asMap().entries.map((entry) {
        final i = entry.key;
        final s = entry.value;
        return Dismissible(
          key: ValueKey("$i${s.title}${s.time}"),
          direction: DismissDirection.endToStart,
          confirmDismiss: (_) async { _confirmDelete(i); return false; },
          background: Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(16)),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.delete_outline_rounded, color: Colors.red.shade400, size: 24),
              const SizedBox(height: 2),
              Text("Delete", style: TextStyle(color: Colors.red.shade400, fontSize: 10, fontWeight: FontWeight.bold)),
            ]),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: s.color.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Row(children: [
              SizedBox(width: 54, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.time, style: TextStyle(color: s.color, fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(s.date, style: TextStyle(color: Colors.grey.shade400, fontSize: 9)),
              ])),
              Container(width: 3, height: 40, margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(color: s.color, borderRadius: BorderRadius.circular(2))),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(s.coach, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: s.color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text(s.spots, style: TextStyle(color: s.color, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(width: 8),
              Column(children: [
                GestureDetector(
                  onTap: () => _openForm(session: s, index: i),
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.edit_outlined, size: 15, color: Color(0xFF6C63FF)),
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () => _confirmDelete(i),
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8)),
                    child: Icon(Icons.delete_outline_rounded, size: 15, color: Colors.red.shade400),
                  ),
                ),
              ]),
            ]),
          ),
        );
      }),
    ]);
  }
}

// ─── QUICK ACCESS ────────────────────────────────────────────
class _QuickAccess extends StatelessWidget {
  const _QuickAccess();

  @override
  Widget build(BuildContext context) {
    final items = [
      {"icon": Icons.people_alt_outlined,    "title": "Members",  "gradient": [const Color(0xFF6C63FF), const Color(0xFF9C27B0)], "page": const MembersPage()},
      {"icon": Icons.sports_outlined,        "title": "Coaches",  "gradient": [const Color(0xFF00C896), const Color(0xFF009688)], "page": const CoachesPage()},
      {"icon": Icons.receipt_long_outlined,  "title": "Plans",    "gradient": [const Color(0xFFF7931E), const Color(0xFFFF5722)], "page": const SubscriptionsPage()},
      {"icon": Icons.analytics_outlined,     "title": "Reports",  "gradient": [const Color(0xFFE91E8C), const Color(0xFF9C27B0)], "page": const ReportsPage()},
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text("Quick Access", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.5, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemBuilder: (context, i) {
          final item   = items[i];
          final colors = item["gradient"] as List<Color>;
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => item["page"] as Widget)),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [BoxShadow(color: colors[0].withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Icon(item["icon"] as IconData, color: Colors.white, size: 26),
                  Text(item["title"] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ]),
              ),
            ),
          );
        },
      ),
    ]);
  }
}

// ─── END OF FILE ─────────────────────────────────────────────
// NotificationsPage → see notifications_page.dart