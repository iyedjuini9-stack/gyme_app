import 'package:flutter/material.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});
  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = "All";

  final List<Map<String, dynamic>> products = [
    {"name": "Whey Protein", "category": "Proteins", "price": 120, "stock": 12, "sold": 50, "icon": Icons.local_drink, "color": const Color(0xFF6C63FF)},
    {"name": "Creatine", "category": "Supplements", "price": 80, "stock": 3, "sold": 40, "icon": Icons.science, "color": const Color(0xFFF7931E)},
    {"name": "Gym Gloves", "category": "Accessories", "price": 35, "stock": 20, "sold": 15, "icon": Icons.sports_handball, "color": const Color(0xFF00C896)},
    {"name": "Pre-Workout", "category": "Supplements", "price": 95, "stock": 0, "sold": 33, "icon": Icons.bolt, "color": const Color(0xFFE91E8C)},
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
      body: SafeArea(
        child: Column(
          children: [
            // HEADER — fixed, cohérent kif el o5rin
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(color: const Color(0xFFF7931E).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.store_outlined, color: Color(0xFFF7931E), size: 20),
                      ),
                      const SizedBox(width: 12),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text("Shop Management", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("Manage your inventory", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                      ]),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => _showAddProductDialog(context),
                        child: Container(width: 36, height: 36,
                            decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                            child: const Icon(Icons.add, color: Color(0xFF6C63FF), size: 20)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TabBar(
                    controller: _tabController,
                    indicatorColor: const Color(0xFF6C63FF),
                    labelColor: const Color(0xFF6C63FF),
                    unselectedLabelColor: Colors.grey,
                    indicatorWeight: 2.5,
                    tabs: const [Tab(text: "Products"), Tab(text: "Analytics")],
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_productsTab(), _analyticsTab()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productsTab() {
    final filtered = _selectedCategory == "All"
        ? products
        : products.where((p) => p["category"] == _selectedCategory).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        Row(children: [
          _miniStat("Revenue Today", "450 TND", Icons.trending_up, const Color(0xFF6C63FF)),
          const SizedBox(width: 12),
          _miniStat("Orders Today", "18", Icons.shopping_bag_outlined, const Color(0xFF00C896)),
        ]),
        const SizedBox(height: 18),
        SizedBox(height: 36, child: ListView(
          scrollDirection: Axis.horizontal,
          children: ["All", "Proteins", "Supplements", "Accessories"].map((cat) {
            final sel = _selectedCategory == cat;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategory = cat),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: sel ? const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]) : null,
                  color: sel ? null : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: sel ? Colors.transparent : Colors.grey.shade200),
                ),
                child: Text(cat, style: TextStyle(color: sel ? Colors.white : Colors.grey.shade700, fontSize: 13, fontWeight: sel ? FontWeight.w600 : FontWeight.normal)),
              ),
            );
          }).toList(),
        )),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: filtered.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.78, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemBuilder: (_, i) => _productCard(filtered[i]),
        ),
      ]),
    );
  }

  Widget _miniStat(String title, String value, IconData icon, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 16)),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
        ]),
      ]),
    ));
  }

  Widget _productCard(Map<String, dynamic> product) {
    final int stock = product["stock"];
    final Color color = product["color"] as Color;
    Color sc; String sl;
    if (stock == 0) { sc = Colors.red; sl = "Out of stock"; }
    else if (stock < 5) { sc = Colors.orange; sl = "Low ($stock left)"; }
    else { sc = Colors.green; sl = "In stock ($stock)"; }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 70, width: double.infinity,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
            child: Icon(product["icon"] as IconData, size: 32, color: color)),
        const SizedBox(height: 10),
        Text(product["name"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 2),
        Text("${product["price"]} TND", style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
        const Spacer(),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(sl, style: TextStyle(color: sc, fontSize: 10, fontWeight: FontWeight.w600))),
        const SizedBox(height: 4),
        Text("Sold: ${product["sold"]}", style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
      ]),
    );
  }

  Widget _analyticsTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.show_chart, color: Color(0xFF6C63FF))),
            const SizedBox(width: 12),
            const Text("Sales Overview", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 16),
          SizedBox(height: 150, child: CustomPaint(painter: _ChartPainter(), child: Container())),
        ])),
        const SizedBox(height: 16),
        _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Top Products", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          _rankItem(1, "Whey Protein", "50 sold", 0.8, const Color(0xFF6C63FF)),
          _rankItem(2, "Creatine", "40 sold", 0.6, const Color(0xFFF7931E)),
          _rankItem(3, "Pre-Workout", "33 sold", 0.5, const Color(0xFFE91E8C)),
        ])),
        const SizedBox(height: 16),
        _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text("Category Revenue", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          _catStat("Proteins", "6,000 TND", 0.75, const Color(0xFF6C63FF)),
          _catStat("Supplements", "3,600 TND", 0.45, const Color(0xFFF7931E)),
          _catStat("Accessories", "525 TND", 0.15, const Color(0xFF00C896)),
        ])),
      ]),
    );
  }

  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]),
    child: child,
  );

  Widget _rankItem(int rank, String name, String sold, double progress, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 14), child: Row(children: [
      Container(width: 26, height: 26, decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Center(child: Text("$rank", style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)))),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 4),
        ClipRRect(borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: progress, minHeight: 6, backgroundColor: color.withOpacity(0.1), valueColor: AlwaysStoppedAnimation<Color>(color))),
      ])),
      const SizedBox(width: 12),
      Text(sold, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
    ]));
  }

  Widget _catStat(String cat, String revenue, double progress, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 14), child: Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(cat, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        Text(revenue, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
      ]),
      const SizedBox(height: 6),
      ClipRRect(borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: progress, minHeight: 8, backgroundColor: color.withOpacity(0.08), valueColor: AlwaysStoppedAnimation<Color>(color))),
    ]));
  }

  void _showAddProductDialog(BuildContext context) {
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            const Text("Add Product", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _field("Product Name", Icons.shopping_bag_outlined),
            const SizedBox(height: 12),
            _field("Price (TND)", Icons.attach_money),
            const SizedBox(height: 12),
            _field("Stock Quantity", Icons.inventory_2_outlined),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text("Add Product", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                )),
          ]),
        ),
      ),
    );
  }

  Widget _field(String label, IconData icon) => TextField(
    style: const TextStyle(fontSize: 14),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 18, color: Colors.grey.shade400),
      filled: true, fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5)),
    ),
  );
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = const Color(0xFF6C63FF).withOpacity(0.12)..style = PaintingStyle.fill;
    final line = Paint()..color = const Color(0xFF6C63FF)..style = PaintingStyle.stroke..strokeWidth = 2.5..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * 0.8)
      ..cubicTo(size.width * 0.15, size.height * 0.5, size.width * 0.3, size.height * 0.65, size.width * 0.4, size.height * 0.45)
      ..cubicTo(size.width * 0.55, size.height * 0.25, size.width * 0.7, size.height * 0.55, size.width * 0.85, size.height * 0.3)
      ..cubicTo(size.width * 0.92, size.height * 0.2, size.width * 0.97, size.height * 0.15, size.width, size.height * 0.12);
    final fillPath = Path.from(path)..lineTo(size.width, size.height)..lineTo(0, size.height)..close();
    canvas.drawPath(fillPath, fill);
    canvas.drawPath(path, line);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}