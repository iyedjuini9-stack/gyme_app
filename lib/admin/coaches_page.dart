import 'package:flutter/material.dart';

class CoachesPage extends StatefulWidget {
  const CoachesPage({super.key});
  @override
  State<CoachesPage> createState() => _CoachesPageState();
}

class _CoachesPageState extends State<CoachesPage> {
  final List<Map<String, dynamic>> coaches = [
    {"name": "Coach Hamza", "specialty": "HIIT & Cardio", "sessions": 24, "rating": 4.9, "status": "Available", "avatar": "H", "color": Color(0xFF6C63FF), "schedule": ["Mon 08:00", "Wed 10:00", "Fri 18:00"], "members": 18},
    {"name": "Coach Mariem", "specialty": "Yoga & Pilates", "sessions": 18, "rating": 4.8, "status": "In Session", "avatar": "M", "color": Color(0xFFE91E8C), "schedule": ["Tue 09:00", "Thu 11:00", "Sat 10:00"], "members": 12},
    {"name": "Coach Ali", "specialty": "Strength Training", "sessions": 31, "rating": 4.7, "status": "Available", "avatar": "A", "color": Color(0xFF00C896), "schedule": ["Mon 17:00", "Wed 17:00", "Fri 17:00"], "members": 22},
    {"name": "Coach Nader", "specialty": "Boxing & MMA", "sessions": 15, "rating": 4.6, "status": "Day Off", "avatar": "N", "color": Color(0xFFF7931E), "schedule": ["Tue 18:00", "Thu 18:00", "Sun 09:00"], "members": 10},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: SafeArea(child: Column(children: [
        // HEADER
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
                child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87))),
            const SizedBox(width: 12),
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF00C896).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.sports, color: Color(0xFF00C896), size: 18)),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Coaches", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("${coaches.length} coaches", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ]),
            const Spacer(),
            GestureDetector(onTap: () {},
                child: Container(width: 36, height: 36, decoration: BoxDecoration(color: const Color(0xFF00C896).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.add, color: Color(0xFF00C896), size: 20))),
          ]),
        ),
        // STATUS SUMMARY
        Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 3))]),
            child: Row(children: [
              _sc("Available", "2", Colors.green), _d(),
              _sc("In Session", "1", const Color(0xFF6C63FF)), _d(),
              _sc("Day Off", "1", Colors.orange), _d(),
              _sc("Total", "4", Colors.grey),
            ])),
        Expanded(child: ListView.builder(physics: const BouncingScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: coaches.length, itemBuilder: (_, i) => _coachCard(context, coaches[i]))),
      ])),
    );
  }

  Widget _sc(String l, String v, Color c) => Expanded(child: Column(children: [
    Text(v, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: c)),
    Text(l, style: TextStyle(color: Colors.grey.shade500, fontSize: 10)),
  ]));
  Widget _d() => Container(width: 1, height: 30, color: Colors.grey.shade100);

  Widget _coachCard(BuildContext context, Map coach) {
    final Color color = coach["color"] as Color;
    Color sc;
    switch (coach["status"]) {
      case "Available": sc = Colors.green; break;
      case "In Session": sc = const Color(0xFF6C63FF); break;
      default: sc = Colors.orange;
    }
    return GestureDetector(
      onTap: () => _showDetail(context, coach),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: color.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))]),
        child: Column(children: [
          Row(children: [
            Container(width: 52, height: 52,
                decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]), shape: BoxShape.circle),
                child: Center(child: Text(coach["avatar"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(coach["name"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 2),
              Text(coach["specialty"], style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              const SizedBox(height: 5),
              Row(children: [
                Icon(Icons.star, size: 13, color: Colors.amber.shade600),
                const SizedBox(width: 3),
                Text("${coach["rating"]}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(width: 10),
                Icon(Icons.fitness_center, size: 13, color: Colors.grey.shade400),
                const SizedBox(width: 3),
                Text("${coach["sessions"]} sessions", style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                const SizedBox(width: 10),
                Icon(Icons.people_outline, size: 13, color: Colors.grey.shade400),
                const SizedBox(width: 3),
                Text("${coach["members"]} members", style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
              ]),
            ])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text(coach["status"], style: TextStyle(color: sc, fontSize: 11, fontWeight: FontWeight.w600))),
          ]),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Row(children: [
            Icon(Icons.calendar_today_outlined, size: 12, color: color),
            const SizedBox(width: 6),
            Expanded(child: Text((coach["schedule"] as List).join(" · "),
                style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis)),
          ]),
        ]),
      ),
    );
  }

  void _showDetail(BuildContext context, Map coach) {
    final Color color = coach["color"] as Color;
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
        builder: (_) => Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Container(width: 72, height: 72,
                decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]), shape: BoxShape.circle),
                child: Center(child: Text(coach["avatar"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28)))),
            const SizedBox(height: 10),
            Text(coach["name"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(coach["specialty"], style: TextStyle(color: Colors.grey.shade500)),
            const SizedBox(height: 16),
            Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: color.withOpacity(0.06), borderRadius: BorderRadius.circular(14)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("Weekly Schedule", style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13)),
                  const SizedBox(height: 8),
                  ...(coach["schedule"] as List).map((s) => Padding(padding: const EdgeInsets.only(bottom: 4),
                      child: Row(children: [Icon(Icons.access_time, size: 13, color: color), const SizedBox(width: 6), Text(s, style: const TextStyle(fontSize: 13))]))),
                ])),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.edit_outlined, size: 16), label: const Text("Edit"),
                  style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.calendar_month_outlined, size: 16), label: const Text("Schedule"),
                  style: ElevatedButton.styleFrom(backgroundColor: color.withOpacity(0.1), foregroundColor: color, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
            ]),
            const SizedBox(height: 8),
          ]),
        ));
  }
}