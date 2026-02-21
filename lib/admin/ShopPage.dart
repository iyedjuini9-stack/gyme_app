import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  String selectedCategory = "All";

  final List<Map<String, dynamic>> products = [
    {
      "name": "Whey Protein",
      "category": "Proteins",
      "price": 120,
      "stock": 12,
      "sold": 50
    },
    {
      "name": "Creatine",
      "category": "Supplements",
      "price": 80,
      "stock": 3,
      "sold": 40
    },
    {
      "name": "Gym Gloves",
      "category": "Accessories",
      "price": 35,
      "stock": 20,
      "sold": 15
    },
  ];

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
  backgroundColor: Colors.white,
  elevation: 0,
  iconTheme: const IconThemeData(color: Colors.deepPurple),
  title: const Text(
    "SHOP MANAGEMENT",
    style: TextStyle(
      color: Colors.deepPurple,
      fontWeight: FontWeight.bold,
    ),
  ),
  bottom: TabBar(
    controller: _tabController,
    indicatorColor: Colors.deepPurple,
    labelColor: Colors.deepPurple,
    unselectedLabelColor: Colors.black54,
    tabs: const [
      Tab(text: "Products"),
      Tab(text: "Analytics"),
    ],
  ),
),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProductsTab(),
          _buildAnalyticsTab(),
        ],
      ),
    );
  }

  /// ---------------- PRODUCTS TAB ----------------

  Widget _buildProductsTab() {
    final filtered = selectedCategory == "All"
        ? products
        : products
            .where((p) => p["category"] == selectedCategory)
            .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildStatsCards(),
          const SizedBox(height: 20),
          _buildCategories(),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (_, i) {
              final p = filtered[i];
              return _productCard(p);
            },
          )
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        _statCard("Revenue Today", "450 TND"),
        const SizedBox(width: 10),
        _statCard("Orders", "18"),
      ],
    );
  }

  Widget _statCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.deepPurple)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      "All",
      "Proteins",
      "Supplements",
      "Accessories"
    ];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (_, i) {
          final cat = categories[i];
          final selected = selectedCategory == cat;
          return GestureDetector(
            onTap: () {
              setState(() => selectedCategory = cat);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? Colors.deepPurple : Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                cat,
                style: TextStyle(
                    color: selected ? Colors.white : Colors.black87),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _productCard(Map product) {
    Color stockColor;

    if (product["stock"] == 0) {
      stockColor = Colors.red;
    } else if (product["stock"] < 5) {
      stockColor = Colors.orange;
    } else {
      stockColor = Colors.green;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.shopping_bag,
                  size: 30, color: Colors.deepPurple),
            ),
          ),
          const SizedBox(height: 10),
          Text(product["name"],
              style:
                  const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text("${product["price"]} TND"),
          const SizedBox(height: 6),
          Text(
            "Stock: ${product["stock"]}",
            style: TextStyle(color: stockColor),
          ),
          const Spacer(),
          Text("Sold: ${product["sold"]}",
              style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  /// ---------------- ANALYTICS TAB ----------------

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _chartCard("Sales Over Time", _lineChart()),
          const SizedBox(height: 20),
          _chartCard("Top Products", _barChart()),
          const SizedBox(height: 20),
          _chartCard("Category Distribution", _pieChart()),
        ],
      ),
    );
  }

  Widget _chartCard(String title, Widget chart) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 10),
          Expanded(child: chart),
        ],
      ),
    );
  }

  Widget _lineChart() {
    return LineChart(
      LineChartData(
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 200),
              FlSpot(1, 350),
              FlSpot(2, 300),
              FlSpot(3, 500),
              FlSpot(4, 450),
            ],
            isCurved: true,
            color: Colors.deepPurple,
            barWidth: 4,
          )
        ],
      ),
    );
  }

  Widget _barChart() {
    return BarChart(
      BarChartData(
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(show: false),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [
            BarChartRodData(toY: 50, color: Colors.deepPurple)
          ]),
          BarChartGroupData(x: 1, barRods: [
            BarChartRodData(toY: 40, color: Colors.orange)
          ]),
          BarChartGroupData(x: 2, barRods: [
            BarChartRodData(toY: 15, color: Colors.green)
          ]),
        ],
      ),
    );
  }

  Widget _pieChart() {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
              value: 50,
              color: Colors.deepPurple,
              title: "Proteins"),
          PieChartSectionData(
              value: 30,
              color: Colors.orange,
              title: "Supp"),
          PieChartSectionData(
              value: 20,
              color: Colors.green,
              title: "Acc"),
        ],
      ),
    );
  }
}