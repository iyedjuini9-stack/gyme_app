import 'package:flutter/material.dart';

class SubscriptionsPage extends StatefulWidget {
  const SubscriptionsPage({super.key});
  @override
  State<SubscriptionsPage> createState() => _SubscriptionsPageState();
}

class _SubscriptionsPageState extends State<SubscriptionsPage> with TickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> plans = [
    {"name": "Basic", "price": "80 TND/mo", "color": Color(0xFF2196F3), "icon": Icons.star_border, "members": 89,
      "features": ["Access to gym floor", "Locker room", "Basic equipment", "1 group class/week"]},
    {"name": "Premium", "price": "150 TND/mo", "color": Color(0xFF6C63FF), "icon": Icons.star_half, "members": 122,
      "features": ["All Basic features", "Unlimited group classes", "1 PT session/month", "Nutrition consultation", "Towel service"]},
    {"name": "VIP", "price": "250 TND/mo", "color": Color(0xFFF7931E), "icon": Icons.star, "members": 34,
      "features": ["All Premium features", "4 PT sessions/month", "Personal locker", "Sauna & spa access", "Priority booking", "Guest passes x2"]},
  ];

  final List<Map<String, dynamic>> recentRenewals = [
    {"name": "Ahmed Ben Ali", "plan": "Premium", "date": "Today", "amount": "150 TND", "color": Color(0xFF6C63FF)},
    {"name": "Karim Gharbi", "plan": "VIP", "date": "Yesterday", "amount": "250 TND", "color": Color(0xFFF7931E)},
    {"name": "Rania Saidi", "plan": "Basic", "date": "3 days ago", "amount": "80 TND", "color": Color(0xFF2196F3)},
    {"name": "Youssef Mansour", "plan": "Basic", "date": "5 days ago", "amount": "80 TND", "color": Color(0xFF2196F3)},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: SafeArea(child: Column(children: [
        // HEADER
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(children: [
            Row(children: [
              GestureDetector(onTap: () => Navigator.pop(context),
                  child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87))),
              const SizedBox(width: 12),
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF00C896).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.receipt_long_outlined, color: Color(0xFF00C896), size: 18)),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("Subscriptions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Manage plans & renewals", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ]),
            ]),
            const SizedBox(height: 14),
            TabBar(controller: _tabController, indicatorColor: const Color(0xFF6C63FF), labelColor: const Color(0xFF6C63FF),
                unselectedLabelColor: Colors.grey, indicatorWeight: 2.5,
                tabs: const [Tab(text: "Plans"), Tab(text: "Renewals")]),
          ]),
        ),
        Expanded(child: TabBarView(controller: _tabController, children: [_plansTab(), _renewalsTab()])),
      ])),
    );
  }

  Widget _plansTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // Summary
        Row(children: [
          _miniStat("Total Members", "245", const Color(0xFF6C63FF), Icons.people),
          const SizedBox(width: 12),
          _miniStat("Monthly Revenue", "22.6K TND", const Color(0xFF00C896), Icons.attach_money),
        ]),
        const SizedBox(height: 20),
        // Distribution bar
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Members Distribution", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 12),
              ClipRRect(borderRadius: BorderRadius.circular(8), child: Row(children: [
                Flexible(flex: 89, child: Container(height: 10, color: const Color(0xFF2196F3))),
                Flexible(flex: 122, child: Container(height: 10, color: const Color(0xFF6C63FF))),
                Flexible(flex: 34, child: Container(height: 10, color: const Color(0xFFF7931E))),
              ])),
              const SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                _legend("Basic", "89", const Color(0xFF2196F3)),
                _legend("Premium", "122", const Color(0xFF6C63FF)),
                _legend("VIP", "34", const Color(0xFFF7931E)),
              ]),
            ])),
        const SizedBox(height: 20),
        ...plans.map((plan) => _planCard(plan)),
      ]),
    );
  }

  Widget _miniStat(String label, String value, Color color, IconData icon) {
    return Expanded(child: Container(padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 16)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
          ])),
        ])));
  }

  Widget _legend(String label, String count, Color color) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
      const SizedBox(width: 5),
      Text("$label ($count)", style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
    ]);
  }

  Widget _planCard(Map plan) {
    final Color color = plan["color"] as Color;
    final bool isPopular = plan["name"] == "Premium";
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(20),
        border: isPopular ? Border.all(color: color, width: 2) : null,
        boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]), borderRadius: const BorderRadius.vertical(top: Radius.circular(18))),
          child: Row(children: [
            Icon(plan["icon"] as IconData, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(plan["name"], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              Text(plan["price"], style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13)),
            ]),
            const Spacer(),
            if (isPopular) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
                child: const Text("Most Popular", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), margin: EdgeInsets.only(left: isPopular ? 6 : 0),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: Text("${plan["members"]} members", style: const TextStyle(color: Colors.white, fontSize: 11))),
          ]),
        ),
        Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ...(plan["features"] as List).map((f) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [
            Icon(Icons.check_circle, size: 16, color: color),
            const SizedBox(width: 8),
            Text(f, style: const TextStyle(fontSize: 13)),
          ]))),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: color, side: BorderSide(color: color), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: const Text("Edit Plan"))),
            const SizedBox(width: 10),
            Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: const Text("Assign"))),
          ]),
        ])),
      ]),
    );
  }

  Widget _renewalsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // Expiring soon alert
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.orange.shade200)),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.orange.withOpacity(0.15), shape: BoxShape.circle),
                  child: const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 18)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("3 Subscriptions Expiring Soon", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.orange)),
                Text("Within the next 7 days", style: TextStyle(color: Colors.orange.shade600, fontSize: 11)),
              ])),
              Icon(Icons.arrow_forward_ios, size: 13, color: Colors.orange.shade300),
            ])),
        const SizedBox(height: 20),
        // Recent renewals
        const Align(alignment: Alignment.centerLeft, child: Text("Recent Renewals", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
        const SizedBox(height: 12),
        ...recentRenewals.map((r) {
          final Color color = r["color"] as Color;
          return Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 3))]),
              child: Row(children: [
                Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.receipt_long, size: 18, color: Colors.grey)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(r["name"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 2),
                  Row(children: [
                    Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(5)),
                        child: Text(r["plan"], style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600))),
                    const SizedBox(width: 6),
                    Text(r["date"], style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
                  ]),
                ])),
                Text(r["amount"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF00C896))),
              ]));
        }),
      ]),
    );
  }
}