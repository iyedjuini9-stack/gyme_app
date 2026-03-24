import 'package:flutter/material.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});
  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> with TickerProviderStateMixin {
  late TabController _tabController;
  String _period = "This Month";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.analytics_outlined, color: Color(0xFF6C63FF), size: 18)),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("Reports & Analytics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Performance overview", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ]),
              const Spacer(),
              // Period selector
              GestureDetector(
                onTap: () => _showPeriodPicker(context),
                child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Text(_period, style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 11, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6C63FF), size: 14),
                    ])),
              ),
            ]),
            const SizedBox(height: 14),
            TabBar(controller: _tabController, indicatorColor: const Color(0xFF6C63FF), labelColor: const Color(0xFF6C63FF),
                unselectedLabelColor: Colors.grey, indicatorWeight: 2.5,
                tabs: const [Tab(text: "Overview"), Tab(text: "Financial"), Tab(text: "Members")]),
          ]),
        ),
        Expanded(child: TabBarView(controller: _tabController, children: [_overviewTab(), _financialTab(), _membersTab()])),
      ])),
    );
  }

  Widget _overviewTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // KPI row
        Row(children: [
          _kpi("Total Members", "245", Icons.people_alt, const Color(0xFF6C63FF), "+12%", true),
          const SizedBox(width: 12),
          _kpi("Active Today", "58", Icons.flash_on, const Color(0xFF00C896), "+5%", true),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _kpi("Revenue", "12K TND", Icons.attach_money, const Color(0xFFF7931E), "+8%", true),
          const SizedBox(width: 12),
          _kpi("Sessions", "128", Icons.fitness_center, const Color(0xFFE91E8C), "-2%", false),
        ]),
        const SizedBox(height: 20),
        // Attendance chart
        _cardWidget("Weekly Attendance", const Color(0xFF6C63FF),
            child: Column(children: [
              SizedBox(height: 140, child: CustomPaint(painter: _BarChartPainter(), child: Container())),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"]
                  .map((d) => Text(d, style: TextStyle(fontSize: 10, color: Colors.grey.shade400))).toList()),
            ])),
        const SizedBox(height: 16),
        // Peak hours
        _cardWidget("Peak Hours", const Color(0xFFF7931E),
            child: Column(children: [
              _peakBar("06:00 - 08:00", 0.45, "Morning"),
              _peakBar("12:00 - 14:00", 0.6, "Midday"),
              _peakBar("17:00 - 20:00", 0.95, "Evening ⭐"),
              _peakBar("20:00 - 22:00", 0.7, "Night"),
            ])),
      ]),
    );
  }

  Widget _financialTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // Revenue vs Expenses
        _cardWidget("Revenue vs Expenses", const Color(0xFF00C896),
            child: Column(children: [
              Row(children: [
                _legendDot(const Color(0xFF00C896), "Revenue"),
                const SizedBox(width: 16),
                _legendDot(const Color(0xFFE91E8C), "Expenses"),
              ]),
              const SizedBox(height: 12),
              SizedBox(height: 140, child: CustomPaint(painter: _LinePainter(), child: Container())),
            ])),
        const SizedBox(height: 16),
        // Income breakdown
        _cardWidget("Income Breakdown", const Color(0xFF6C63FF),
            child: Column(children: [
              _incomeRow("Memberships", "9,200 TND", 0.72, const Color(0xFF6C63FF)),
              _incomeRow("Shop Sales", "1,800 TND", 0.28, const Color(0xFFF7931E)),
              _incomeRow("PT Sessions", "1,100 TND", 0.17, const Color(0xFF00C896)),
              _incomeRow("Events", "300 TND", 0.05, const Color(0xFFE91E8C)),
            ])),
        const SizedBox(height: 16),
        // Expense breakdown
        _cardWidget("Expense Breakdown", const Color(0xFFE91E8C),
            child: Column(children: [
              _incomeRow("Staff Salaries", "4,500 TND", 0.75, const Color(0xFF6C63FF)),
              _incomeRow("Equipment", "1,200 TND", 0.2, const Color(0xFFF7931E)),
              _incomeRow("Utilities", "800 TND", 0.13, const Color(0xFF00C896)),
              _incomeRow("Marketing", "400 TND", 0.07, const Color(0xFFE91E8C)),
            ])),
      ]),
    );
  }

  Widget _membersTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        // Member growth
        _cardWidget("Member Growth", const Color(0xFF6C63FF),
            child: Column(children: [
              SizedBox(height: 140, child: CustomPaint(painter: _LinePainter(), child: Container())),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: ["Jan","Feb","Mar","Apr","May","Jun"]
                  .map((m) => Text(m, style: TextStyle(fontSize: 10, color: Colors.grey.shade400))).toList()),
            ])),
        const SizedBox(height: 16),
        // Plan distribution
        _cardWidget("Plan Distribution", const Color(0xFF00C896),
            child: Column(children: [
              _planDistRow("Basic", 89, 245, const Color(0xFF2196F3)),
              _planDistRow("Premium", 122, 245, const Color(0xFF6C63FF)),
              _planDistRow("VIP", 34, 245, const Color(0xFFF7931E)),
            ])),
        const SizedBox(height: 16),
        // Retention
        _cardWidget("Retention Stats", const Color(0xFFE91E8C),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _retentionStat("Retention", "87%", Colors.green),
              Container(width: 1, height: 50, color: Colors.grey.shade100),
              _retentionStat("Churn Rate", "13%", Colors.red),
              Container(width: 1, height: 50, color: Colors.grey.shade100),
              _retentionStat("New/Month", "+18", const Color(0xFF6C63FF)),
            ])),
      ]),
    );
  }

  Widget _kpi(String label, String value, IconData icon, Color color, String trend, bool up) {
    return Expanded(child: Container(padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 38, height: 38, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18)),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: up ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                child: Text(trend, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: up ? Colors.green : Colors.red))),
          ]),
        ])));
  }

  Widget _cardWidget(String title, Color color, {required Widget child}) {
    return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 4, height: 18, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ]),
          const SizedBox(height: 14),
          child,
        ]));
  }

  Widget _peakBar(String time, double val, String label) {
    return Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(children: [
      SizedBox(width: 110, child: Text(time, style: TextStyle(fontSize: 11, color: Colors.grey.shade500))),
      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: val, minHeight: 8, backgroundColor: const Color(0xFFF7931E).withOpacity(0.1), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF7931E))))),
      const SizedBox(width: 8),
      Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
    ]));
  }

  Widget _incomeRow(String label, String amount, double val, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        Text(amount, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
      ]),
      const SizedBox(height: 5),
      ClipRRect(borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: val, minHeight: 7, backgroundColor: color.withOpacity(0.08), valueColor: AlwaysStoppedAnimation<Color>(color))),
    ]));
  }

  Widget _planDistRow(String plan, int count, int total, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
      const SizedBox(width: 8),
      SizedBox(width: 70, child: Text(plan, style: const TextStyle(fontSize: 13))),
      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: count / total, minHeight: 8, backgroundColor: color.withOpacity(0.08), valueColor: AlwaysStoppedAnimation<Color>(color)))),
      const SizedBox(width: 10),
      Text("$count", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: color)),
    ]));
  }

  Widget _retentionStat(String label, String value, Color color) {
    return Column(children: [
      Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
    ]);
  }

  Widget _legendDot(Color color, String label) {
    return Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 5),
      Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
    ]);
  }

  void _showPeriodPicker(BuildContext context) {
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, builder: (_) => Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        const Text("Select Period", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...["This Week", "This Month", "Last 3 Months", "This Year"].map((p) => ListTile(
          title: Text(p),
          trailing: _period == p ? const Icon(Icons.check, color: Color(0xFF6C63FF)) : null,
          onTap: () { setState(() => _period = p); Navigator.pop(context); },
        )),
      ]),
    ));
  }
}

class _BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final values = [0.55, 0.7, 0.6, 0.85, 0.75, 0.9, 0.65];
    const color = Color(0xFF6C63FF);
    final barWidth = size.width / (values.length * 2);
    final paint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < values.length; i++) {
      final x = i * (size.width / values.length) + barWidth / 2;
      final barH = size.height * values[i];
      final rect = RRect.fromRectAndRadius(Rect.fromLTWH(x, size.height - barH, barWidth, barH), const Radius.circular(4));
      paint.color = i == 5 ? color : color.withOpacity(0.3);
      canvas.drawRRect(rect, paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final line1 = Paint()..color = const Color(0xFF00C896)..style = PaintingStyle.stroke..strokeWidth = 2.5..strokeCap = StrokeCap.round;
    final line2 = Paint()..color = const Color(0xFFE91E8C)..style = PaintingStyle.stroke..strokeWidth = 2.5..strokeCap = StrokeCap.round;
    final fill1 = Paint()..color = const Color(0xFF00C896).withOpacity(0.1)..style = PaintingStyle.fill;
    final pts1 = [0.6, 0.7, 0.65, 0.8, 0.75, 0.9];
    final pts2 = [0.4, 0.35, 0.45, 0.38, 0.42, 0.4];
    _drawLine(canvas, size, pts1, line1, fill1);
    _drawLine(canvas, size, pts2, line2, null);
  }
  void _drawLine(Canvas canvas, Size size, List<double> pts, Paint p, Paint? fill) {
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = i * size.width / (pts.length - 1);
      final y = size.height * (1 - pts[i]);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    if (fill != null) {
      final fp = Path.from(path)..lineTo(size.width, size.height)..lineTo(0, size.height)..close();
      canvas.drawPath(fp, fill);
    }
    canvas.drawPath(path, p);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}