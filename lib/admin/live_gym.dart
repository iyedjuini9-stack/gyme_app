import 'package:flutter/material.dart';

class LiveGymPage extends StatefulWidget {
  const LiveGymPage({super.key});
  @override
  State<LiveGymPage> createState() => _LiveGymPageState();
}

class _LiveGymPageState extends State<LiveGymPage> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late Animation<double> _pulseAnim;
  late Animation<double> _fadeAnim;

  final int currentOccupancy = 58;
  final int maxCapacity = 100;
  bool _showAllFeed = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.96, end: 1.04)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  Color get _headerColor {
    final p = currentOccupancy / maxCapacity;
    if (p > 0.7) return const Color(0xFFE53935);
    if (p > 0.4) return const Color(0xFFF7931E);
    return const Color(0xFF00C896);
  }

  String get _statusText {
    final p = currentOccupancy / maxCapacity;
    if (p > 0.7) return "BUSY";
    if (p > 0.4) return "MODERATE";
    return "QUIET";
  }

  @override
  Widget build(BuildContext context) {
    final occupancyPercent = (currentOccupancy / maxCapacity * 100).round();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _buildHeader(occupancyPercent),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    _buildQuickStats(),
                    const SizedBox(height: 20),
                    _sectionHeader("Zone Activity", null),
                    const SizedBox(height: 10),
                    _buildZones(),
                    const SizedBox(height: 20),
                    _sectionHeader("Peak Hours Today", "Busiest moments"),
                    const SizedBox(height: 10),
                    _buildPeakHours(),
                    const SizedBox(height: 20),
                    _sectionHeader("Active Sessions", "Today"),
                    const SizedBox(height: 10),
                    _buildSessions(),
                    const SizedBox(height: 20),
                    _sectionHeader("Equipment Status", null),
                    const SizedBox(height: 10),
                    _buildEquipment(),
                    const SizedBox(height: 20),
                    _sectionHeader("Members In Gym", "$currentOccupancy active"),
                    const SizedBox(height: 10),
                    _buildMembersGrid(),
                    const SizedBox(height: 20),
                    _sectionHeader("Live Feed", null),
                    const SizedBox(height: 10),
                    _buildLiveFeed(),
                    const SizedBox(height: 16),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── HEADER ─────────────────────────────────────

  Widget _buildHeader(int occupancyPercent) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_headerColor, _headerColor.withOpacity(0.7)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
      ),
      child: Column(children: [
        // Top row
        Row(children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.videocam, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("Live Gym Status", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Real-time monitoring", style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 12)),
          ]),
          const Spacer(),
          ScaleTransition(
            scale: _pulseAnim,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                Container(width: 7, height: 7, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                const SizedBox(width: 5),
                const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: 18),
        // Main card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Row(children: [
            // Circular progress
            SizedBox(
              width: 84, height: 84,
              child: Stack(alignment: Alignment.center, children: [
                SizedBox(
                  width: 84, height: 84,
                  child: CircularProgressIndicator(
                    value: currentOccupancy / maxCapacity,
                    strokeWidth: 8,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                Column(mainAxisSize: MainAxisSize.min, children: [
                  Text("$occupancyPercent%", style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("full", style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 10)),
                ]),
              ]),
            ),
            const SizedBox(width: 16),
            Container(width: 1, height: 70, color: Colors.white.withOpacity(0.25)),
            const SizedBox(width: 16),
            Expanded(child: Column(children: [
              _headerStat(Icons.people, "$currentOccupancy / $maxCapacity", "Capacity"),
              const SizedBox(height: 8),
              _headerStat(Icons.sports, "4 Active", "Coaches"),
              const SizedBox(height: 8),
              _headerStat(Icons.thermostat, "22°C", "Temperature"),
            ])),
            const SizedBox(width: 8),
            Container(width: 1, height: 70, color: Colors.white.withOpacity(0.25)),
            const SizedBox(width: 16),
            Column(children: [
              _headerStat(Icons.access_time, "06:00", "Opens"),
              const SizedBox(height: 8),
              _headerStat(Icons.nightlight_round, "23:00", "Closes"),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
                child: Text(_statusText, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }

  Widget _headerStat(IconData icon, String value, String label) {
    return Row(children: [
      Icon(icon, color: Colors.white.withOpacity(0.8), size: 13),
      const SizedBox(width: 5),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.65), fontSize: 9)),
      ]),
    ]);
  }

  // ── QUICK STATS ────────────────────────────────

  Widget _buildQuickStats() {
    final stats = [
      {"icon": Icons.login, "value": "23", "label": "Check-ins", "color": const Color(0xFF6C63FF)},
      {"icon": Icons.timer_outlined, "value": "48m", "label": "Avg Time", "color": const Color(0xFF00C896)},
      {"icon": Icons.local_fire_department, "value": "3", "label": "Sessions", "color": const Color(0xFFF7931E)},
      {"icon": Icons.trending_up, "value": "+12%", "label": "vs Yesterday", "color": const Color(0xFFE91E8C)},
    ];
    return Row(
      children: List.generate(stats.length, (i) {
        final s = stats[i];
        final color = s["color"] as Color;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Column(children: [
              Container(width: 34, height: 34,
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(s["icon"] as IconData, color: color, size: 16)),
              const SizedBox(height: 6),
              Text(s["value"] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text(s["label"] as String, style: TextStyle(color: Colors.grey.shade400, fontSize: 9), textAlign: TextAlign.center),
            ]),
          ),
        );
      }),
    );
  }

  // ── ZONES ──────────────────────────────────────

  Widget _buildZones() {
    final zones = [
      {"title": "Cardio Area", "current": 22, "max": 40, "color": const Color(0xFF2196F3), "icon": Icons.directions_run},
      {"title": "Weight Area", "current": 18, "max": 30, "color": const Color(0xFF00C896), "icon": Icons.fitness_center},
      {"title": "Stretching", "current": 8, "max": 20, "color": const Color(0xFFF7931E), "icon": Icons.self_improvement},
      {"title": "Group Class", "current": 10, "max": 30, "color": const Color(0xFF9C27B0), "icon": Icons.groups},
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: zones.asMap().entries.map((e) {
          final z = e.value;
          final color = z["color"] as Color;
          final current = z["current"] as int;
          final max = z["max"] as int;
          return Column(children: [
            Row(children: [
              Container(width: 36, height: 36,
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(z["icon"] as IconData, color: color, size: 17)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(z["title"] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  Row(children: [
                    Text("$current", style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
                    Text("/$max", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                  ]),
                ]),
                const SizedBox(height: 6),
                Stack(children: [
                  Container(height: 7, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6))),
                  FractionallySizedBox(
                    widthFactor: current / max,
                    child: Container(height: 7,
                      decoration: BoxDecoration(
                        color: color, borderRadius: BorderRadius.circular(6),
                        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 1))],
                      )),
                  ),
                ]),
              ])),
            ]),
            if (e.key < zones.length - 1) Divider(height: 16, color: Colors.grey.shade100),
          ]);
        }).toList(),
      ),
    );
  }

  // ── PEAK HOURS HEATMAP ─────────────────────────

  Widget _buildPeakHours() {
    final hours = [
      {"h": "6", "v": 0.15}, {"h": "7", "v": 0.35}, {"h": "8", "v": 0.60},
      {"h": "9", "v": 0.45}, {"h": "10", "v": 0.30}, {"h": "11", "v": 0.25},
      {"h": "12", "v": 0.40}, {"h": "13", "v": 0.35}, {"h": "14", "v": 0.20},
      {"h": "15", "v": 0.25}, {"h": "16", "v": 0.45}, {"h": "17", "v": 0.70},
      {"h": "18", "v": 0.90}, {"h": "19", "v": 0.85}, {"h": "20", "v": 0.65},
      {"h": "21", "v": 0.40}, {"h": "22", "v": 0.20},
    ];
    final now = DateTime.now().hour;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        SizedBox(
          height: 72,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: hours.map((h) {
              final val = h["v"] as double;
              final isNow = int.tryParse(h["h"] as String) == now;
              Color barColor;
              if (val > 0.7) barColor = const Color(0xFFE53935);
              else if (val > 0.4) barColor = const Color(0xFFF7931E);
              else barColor = const Color(0xFF00C896);
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1.5),
                  child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                    if (isNow)
                      Container(width: 5, height: 5, margin: const EdgeInsets.only(bottom: 2),
                          decoration: const BoxDecoration(color: Color(0xFF6C63FF), shape: BoxShape.circle)),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 700),
                      curve: Curves.easeOut,
                      height: (val * 58).clamp(4.0, 58.0),
                      decoration: BoxDecoration(
                        color: isNow ? const Color(0xFF6C63FF) : barColor.withOpacity(0.75),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      ),
                    ),
                  ]),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: hours.map((h) {
            final isNow = int.tryParse(h["h"] as String) == now;
            return Expanded(child: Text(h["h"] as String, textAlign: TextAlign.center,
              style: TextStyle(fontSize: 8, color: isNow ? const Color(0xFF6C63FF) : Colors.grey.shade400,
                  fontWeight: isNow ? FontWeight.bold : FontWeight.normal)));
          }).toList(),
        ),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _legendDot(const Color(0xFF00C896), "Quiet"),
          const SizedBox(width: 12),
          _legendDot(const Color(0xFFF7931E), "Moderate"),
          const SizedBox(width: 12),
          _legendDot(const Color(0xFFE53935), "Busy"),
          const SizedBox(width: 12),
          _legendDot(const Color(0xFF6C63FF), "Now"),
        ]),
      ]),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(children: [
      Container(width: 8, height: 8, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
    ]);
  }

  // ── ACTIVE SESSIONS ────────────────────────────

  Widget _buildSessions() {
    final sessions = [
      {"title": "HIIT Training", "coach": "Coach Hamza", "time": "18:00 - 19:00", "spots": "8/10", "color": const Color(0xFFE91E8C), "status": "LIVE"},
      {"title": "Morning Yoga", "coach": "Coach Mariem", "time": "08:00 - 09:00", "spots": "12/15", "color": const Color(0xFF6C63FF), "status": "DONE"},
      {"title": "Cardio Blast", "coach": "Coach Ali", "time": "20:00 - 21:00", "spots": "5/15", "color": const Color(0xFF00C896), "status": "SOON"},
    ];
    return Column(
      children: sessions.map((s) {
        final color = s["color"] as Color;
        final status = s["status"] as String;
        Color sc = status == "LIVE" ? Colors.red : status == "DONE" ? Colors.grey : const Color(0xFF00C896);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: color.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3))],
          ),
          child: Row(children: [
            Container(width: 4, height: 52, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(s["title"] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (status == "LIVE") Container(width: 5, height: 5, margin: const EdgeInsets.only(right: 3), decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                    Text(status, style: TextStyle(color: sc, fontSize: 9, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ]),
              const SizedBox(height: 3),
              Text(s["coach"] as String, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              const SizedBox(height: 2),
              Text(s["time"] as String, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w500)),
            ])),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text(s["spots"] as String, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(height: 4),
              Text("spots", style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
            ]),
          ]),
        );
      }).toList(),
    );
  }

  // ── EQUIPMENT STATUS ───────────────────────────

  Widget _buildEquipment() {
    final equipment = [
      {"name": "Treadmills", "total": 12, "available": 4, "icon": Icons.directions_run, "color": const Color(0xFF2196F3)},
      {"name": "Bikes", "total": 8, "available": 6, "icon": Icons.pedal_bike, "color": const Color(0xFF00C896)},
      {"name": "Benches", "total": 10, "available": 3, "icon": Icons.fitness_center, "color": const Color(0xFFF7931E)},
      {"name": "Cables", "total": 6, "available": 2, "icon": Icons.cable, "color": const Color(0xFFE91E8C)},
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        // Header row
        Row(children: [
          Expanded(flex: 3, child: Text("Equipment", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade400))),
          Expanded(flex: 4, child: Text("Availability", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade400))),
          Expanded(flex: 2, child: Text("Free", textAlign: TextAlign.right, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade400))),
        ]),
        Divider(height: 14, color: Colors.grey.shade100),
        ...equipment.map((eq) {
          final color = eq["color"] as Color;
          final total = eq["total"] as int;
          final avail = eq["available"] as int;
          final pct = avail / total;
          Color barColor = pct > 0.5 ? const Color(0xFF00C896) : pct > 0.25 ? const Color(0xFFF7931E) : Colors.red;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [
              Expanded(flex: 3, child: Row(children: [
                Container(width: 30, height: 30,
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Icon(eq["icon"] as IconData, color: color, size: 15)),
                const SizedBox(width: 8),
                Expanded(child: Text(eq["name"] as String, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
              ])),
              Expanded(flex: 4, child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Stack(children: [
                  Container(height: 6, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4))),
                  FractionallySizedBox(widthFactor: pct,
                    child: Container(height: 6, decoration: BoxDecoration(color: barColor, borderRadius: BorderRadius.circular(4)))),
                ]),
              )),
              Expanded(flex: 2, child: Text("$avail/$total", textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: barColor))),
            ]),
          );
        }),
      ]),
    );
  }

  // ── MEMBERS GRID ───────────────────────────────

  Widget _buildMembersGrid() {
    final members = [
      {"name": "Ahmed", "zone": "Cardio", "time": "32m", "color": const Color(0xFF6C63FF)},
      {"name": "Youssef", "zone": "Weights", "time": "18m", "color": const Color(0xFF00C896)},
      {"name": "Rania", "zone": "Yoga", "time": "45m", "color": const Color(0xFFE91E8C)},
      {"name": "Karim", "zone": "Cardio", "time": "9m", "color": const Color(0xFFF7931E)},
      {"name": "Sarra", "zone": "Weights", "time": "55m", "color": const Color(0xFF2196F3)},
      {"name": "Hamza", "zone": "Class", "time": "21m", "color": const Color(0xFF9C27B0)},
    ];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        ...members.asMap().entries.map((e) {
          final m = e.value;
          final color = m["color"] as Color;
          return Column(children: [
            Row(children: [
              Container(width: 36, height: 36,
                decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
                child: Center(child: Text((m["name"] as String)[0], style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15)))),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m["name"] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                Text(m["zone"] as String, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
                child: Row(children: [
                  Icon(Icons.timer_outlined, size: 11, color: color),
                  const SizedBox(width: 3),
                  Text(m["time"] as String, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
                ]),
              ),
            ]),
            if (e.key < members.length - 1) Divider(height: 12, color: Colors.grey.shade100),
          ]);
        }),
        const SizedBox(height: 10),
        Text("See all $currentOccupancy members →",
            style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  // ── LIVE FEED ──────────────────────────────────

  Widget _buildLiveFeed() {
    final feed = [
      {"title": "Ahmed started workout", "time": "2 min ago", "icon": Icons.fitness_center, "color": const Color(0xFF2196F3)},
      {"title": "Coach Hamza leading HIIT", "time": "5 min ago", "icon": Icons.flash_on, "color": const Color(0xFFF7931E)},
      {"title": "New PR: Bench Press 80kg 🏆", "time": "8 min ago", "icon": Icons.emoji_events, "color": const Color(0xFF00C896)},
      {"title": "Youssef joined Cardio zone", "time": "12 min ago", "icon": Icons.directions_run, "color": const Color(0xFF9C27B0)},
      {"title": "Rania finished session", "time": "18 min ago", "icon": Icons.check_circle_outline, "color": Colors.green},
      {"title": "Treadmill #3 under maintenance", "time": "22 min ago", "icon": Icons.build_outlined, "color": Colors.orange},
    ];
    final visible = _showAllFeed ? feed : feed.take(3).toList();
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        ...visible.asMap().entries.map((e) {
          final item = e.value;
          final color = item["color"] as Color;
          return Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(children: [
                Container(width: 36, height: 36,
                    decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                    child: Icon(item["icon"] as IconData, color: color, size: 17)),
                const SizedBox(width: 12),
                Expanded(child: Text(item["title"] as String, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13))),
                const SizedBox(width: 8),
                Row(children: [
                  Text(item["time"] as String, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
                  const SizedBox(width: 6),
                  Container(width: 6, height: 6, decoration: BoxDecoration(color: color.withOpacity(0.7), shape: BoxShape.circle)),
                ]),
              ]),
            ),
            if (e.key < visible.length - 1) Divider(height: 1, indent: 60, color: Colors.grey.shade100),
          ]);
        }),
        GestureDetector(
          onTap: () => setState(() => _showAllFeed = !_showAllFeed),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(18), bottomRight: Radius.circular(18)),
            ),
            child: Center(
              child: Text(
                _showAllFeed ? "Show less ↑" : "Show all ${feed.length} events ↓",
                style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  // ── HELPERS ────────────────────────────────────

  Widget _sectionHeader(String title, String? sub) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        if (sub != null) Text(sub, style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
      ],
    );
  }
}