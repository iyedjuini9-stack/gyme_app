import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});
  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<Map<String, dynamic>> _activities = [
    {"icon": Icons.person_add_outlined,    "color": const Color(0xFF00C896), "title": "Ahmed joined the gym",          "subtitle": "New member registration",        "time": "2 min ago",  "read": false},
    {"icon": Icons.shopping_bag_outlined,  "color": const Color(0xFFF7931E), "title": "Whey Protein sold",             "subtitle": "120 TND — Shop transaction",     "time": "5 min ago",  "read": false},
    {"icon": Icons.chat_bubble_outline,    "color": const Color(0xFFE91E8C), "title": "New message in Community",      "subtitle": "Coach Hamza posted an update",   "time": "10 min ago", "read": false},
    {"icon": Icons.fitness_center,         "color": const Color(0xFF6C63FF), "title": "Coach Hamza started session",   "subtitle": "HIIT Training — 10 members",     "time": "18 min ago", "read": true},
    {"icon": Icons.warning_amber_outlined, "color": Colors.orange,           "title": "Creatine stock low",            "subtitle": "Only 3 units remaining",         "time": "1 hr ago",   "read": true},
    {"icon": Icons.receipt_long_outlined,  "color": const Color(0xFF9C27B0), "title": "3 subscriptions expiring soon", "subtitle": "Renewal needed this week",       "time": "2 hr ago",   "read": true},
    {"icon": Icons.star_outline_rounded,   "color": const Color(0xFF2196F3), "title": "New review from Sara",          "subtitle": "⭐⭐⭐⭐⭐ Excellent service!",  "time": "3 hr ago",   "read": true},
    {"icon": Icons.event_outlined,         "color": const Color(0xFF00C896), "title": "Morning Yoga fully booked",     "subtitle": "15/15 spots — Today 08:00",      "time": "4 hr ago",   "read": true},
    {"icon": Icons.person_remove_outlined, "color": Colors.redAccent,        "title": "Member Karim cancelled",        "subtitle": "Cardio Blast — refund pending",  "time": "5 hr ago",   "read": true},
    {"icon": Icons.bar_chart_outlined,     "color": const Color(0xFF6C63FF), "title": "Weekly report is ready",        "subtitle": "Tap to view full analytics",     "time": "Yesterday",  "read": true},
  ];

  int get _unreadCount => _activities.where((a) => a["read"] == false).length;

  void _markAllRead() => setState(() { for (var a in _activities) a["read"] = true; });

  void _deleteActivity(int index) {
    setState(() => _activities.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text("Notification removed"),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.grey.shade800,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final unread = _activities.where((a) => !a["read"]).toList();
    final read   = _activities.where((a) =>  a["read"]).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: CustomScrollView(slivers: [

        // ── App Bar
        SliverAppBar(
          expandedHeight: 120,
          pinned: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Colors.black87),
            ),
          ),
          actions: [
            if (_unreadCount > 0)
              GestureDetector(
                onTap: _markAllRead,
                child: Container(
                  margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C63FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.3)),
                  ),
                  child: const Text("Mark all read",
                      style: TextStyle(color: Color(0xFF6C63FF), fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 16),
                child: Row(children: [
                  const SizedBox(width: 40),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text("Notifications",
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      Text(
                        _unreadCount > 0 ? "$_unreadCount unread" : "All caught up!",
                        style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                      ),
                    ],
                  )),
                ]),
              )),
            ),
          ),
        ),

        // ── Content
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // New
            if (unread.isNotEmpty) ...[
              _sectionHeader("New", unread.length, const Color(0xFF6C63FF)),
              const SizedBox(height: 10),
              ..._buildItems(unread, isUnread: true),
              const SizedBox(height: 20),
            ],

            // Earlier
            if (read.isNotEmpty) ...[
              _sectionHeader("Earlier", read.length, Colors.grey),
              const SizedBox(height: 10),
              ..._buildItems(read, isUnread: false),
            ],

            const SizedBox(height: 30),

            // Clear All Button
            if (_activities.isNotEmpty)
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Container(
                          width: 64, height: 64,
                          decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
                          child: Icon(Icons.delete_sweep_outlined, color: Colors.red.shade400, size: 32),
                        ),
                        const SizedBox(height: 16),
                        const Text("Clear All", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text("Remove all notifications?",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                        const SizedBox(height: 24),
                        Row(children: [
                          Expanded(child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              side: BorderSide(color: Colors.grey.shade200),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text("Cancel",
                                style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                          )),
                          const SizedBox(width: 12),
                          Expanded(child: ElevatedButton(
                            onPressed: () { setState(() => _activities.clear()); Navigator.pop(context); },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text("Clear All", style: TextStyle(fontWeight: FontWeight.bold)),
                          )),
                        ]),
                      ]),
                    ),
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.red.shade100),
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.delete_sweep_outlined, color: Colors.red.shade400, size: 18),
                    const SizedBox(width: 8),
                    Text("Clear All Notifications",
                        style: TextStyle(color: Colors.red.shade400, fontWeight: FontWeight.bold, fontSize: 14)),
                  ]),
                ),
              ),

            const SizedBox(height: 16),
          ]),
        )),
      ]),
    );
  }

  Widget _sectionHeader(String title, int count, Color color) => Row(children: [
    Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
    const SizedBox(width: 8),
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Text("$count", style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    ),
  ]);

  List<Widget> _buildItems(List<Map<String, dynamic>> items, {required bool isUnread}) {
    return items.map((item) {
      final globalIndex = _activities.indexOf(item);
      final color = item["color"] as Color;
      return Dismissible(
        key: ValueKey("${item["title"]}${item["time"]}"),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => _deleteActivity(globalIndex),
        background: Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(16)),
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: Icon(Icons.delete_outline_rounded, color: Colors.red.shade400, size: 24),
        ),
        child: GestureDetector(
          onTap: () => setState(() => item["read"] = true),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isUnread ? Colors.white : Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: isUnread ? Border.all(color: color.withOpacity(0.2)) : null,
              boxShadow: [BoxShadow(
                color: isUnread ? color.withOpacity(0.08) : Colors.grey.withOpacity(0.04),
                blurRadius: 10, offset: const Offset(0, 3),
              )],
            ),
            child: Row(children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: color.withOpacity(isUnread ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item["icon"] as IconData,
                    color: color.withOpacity(isUnread ? 1.0 : 0.6), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(item["title"] as String, style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: isUnread ? FontWeight.bold : FontWeight.w500,
                  color: isUnread ? Colors.black87 : Colors.grey.shade600,
                )),
                const SizedBox(height: 3),
                Text(item["subtitle"] as String,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
              ])),
              const SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(item["time"] as String,
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                if (isUnread) ...[
                  const SizedBox(height: 6),
                  Container(width: 8, height: 8,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                ],
              ]),
            ]),
          ),
        ),
      );
    }).toList();
  }
}