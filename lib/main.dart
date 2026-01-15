import 'package:flutter/material.dart';

void main() {
  runApp(const GymApp());
}

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardPage(),
    ); 
  }
}

/* =========================
   📊 DASHBOARD
========================= */

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gym Dashboard")),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: [
          _Card("GYM LIVE", Icons.monitor_heart, () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const GymLivePage()));
          }),
          _Card("SHOP", Icons.shopping_cart, () {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => const ShopPage()));
          }),
          _Card("COMMUNAUTÉ", Icons.chat, () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ChatPage()));
          }),
          _Card("PLANNING", Icons.calendar_month, () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const PlanningPage()));
          }),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _Card(this.title, this.icon, this.onTap);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 6,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50),      
            const SizedBox(height: 10),
            Text(title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

/* =========================
   🏋️ GYM LIVE
========================= */

class GymLivePage extends StatelessWidget {
  const GymLivePage({super.key});

  // Données simulées
  final int currentPeople = 18;
  final int maxCapacity = 30;
  final int daysRemaining = 5;
  final bool isOpen = true;

  // Discipline
  final int attendedDays = 12;
  final int plannedDays = 16;

  final List<Map<String, dynamic>> coaches = const [
    {"name": "Coach Ahmed", "speciality": "Musculation", "available": true},
    {"name": "Coach Sarah", "speciality": "Cardio", "available": false},
    {"name": "Coach Youssef", "speciality": "CrossFit", "available": true},
  ];

  double get disciplinePercent =>
      attendedDays / plannedDays;

  Color getDisciplineColor() {
    if (disciplinePercent >= 0.8) return Colors.green;
    if (disciplinePercent >= 0.5) return Colors.orange;
    return Colors.red;
  }

  String getDisciplineLevel() {
    if (disciplinePercent >= 0.8) return "Excellent";
    if (disciplinePercent >= 0.5) return "Moyen";
    return "Faible";
  }

  String getDisciplineAdvice() {
    if (disciplinePercent >= 0.8) {
      return "Très bonne discipline, continue ainsi 💪";
    } else if (disciplinePercent >= 0.5) {
      return "Bon effort, essaye d'être plus régulier 🔁";
    } else {
      return "Plus de régularité améliorera tes résultats 🚀";
    }
  }

  @override
  Widget build(BuildContext context) {
    double occupancy = currentPeople / maxCapacity;

    return Scaffold(
      appBar: AppBar(title: const Text("Live Gym Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🔵 Encombrement
            _circleIndicator(
              title: "Encombrement",
              percent: occupancy,
              color: occupancy < 0.6
                  ? Colors.green
                  : occupancy < 0.85
                      ? Colors.orange
                      : Colors.red,
            ),

            const SizedBox(height: 20),

            // 🎯 Discipline
            _circleIndicator(
              title: "Discipline",
              percent: disciplinePercent,
              color: getDisciplineColor(),
              subtitle:
                  "${(disciplinePercent * 100).toInt()}% • ${getDisciplineLevel()}",
            ),

            const SizedBox(height: 20),

            _infoCard(Icons.people, "Personnes", "$currentPeople / $maxCapacity"),
            _infoCard(
              isOpen ? Icons.lock_open : Icons.lock,
              "État de la salle",
              isOpen ? "Ouverte" : "Fermée",
              color: isOpen ? Colors.green : Colors.red,
            ),
            _infoCard(
              Icons.calendar_today,
              "Abonnement",
              "$daysRemaining jours restants",
              color: daysRemaining <= 3 ? Colors.red : Colors.green,
            ),

            // 💡 Conseil discipline
            Card(
              child: ListTile(
                leading: const Icon(Icons.emoji_events,
                    color: Colors.amber),
                title: const Text("Discipline"),
                subtitle: Text(getDisciplineAdvice()),
              ),
            ),

            const SizedBox(height: 20),

            // 👨‍🏫 Coaches
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Coachs disponibles",
                style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            ...coaches.map(
              (c) => Card(
                child: ListTile(
                  leading: Icon(Icons.person,
                      color:
                          c["available"] ? Colors.green : Colors.grey),
                  title: Text(c["name"]),
                  subtitle: Text(c["speciality"]),
                  trailing: Text(
                    c["available"] ? "Disponible" : "Occupé",
                    style: TextStyle(
                      color: c["available"]
                          ? Colors.green
                          : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIndicator({
    required String title,
    required double percent,
    required Color color,
    String? subtitle,
  }) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          width: 160,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: percent,
                strokeWidth: 14,
                backgroundColor: Colors.grey.shade300,
                valueColor:
                    AlwaysStoppedAnimation<Color>(color),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${(percent * 100).toInt()}%",
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                  if (subtitle != null)
                    Text(subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(title,
            style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _infoCard(IconData icon, String title, String value,
      {Color color = Colors.blue}) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: Text(
          value,
          style:
              TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}


/* =========================
   🛒 SHOP PAGE
========================= */


class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage>
    with SingleTickerProviderStateMixin {
  List<Product> products = [];
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("SHOP",
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          final product = await Navigator.push<Product>(
            context,
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => const AddProductPage(),
              transitionsBuilder: (_, anim, __, child) {
                return SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 1),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                );
              },
            ),
          );
          if (product != null) {
            setState(() => products.add(product));
          }
        },
      ),
      body: products.isEmpty
          ? const Center(
              child: Text(
                "Aucun produit",
                style: TextStyle(color: Colors.white70),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: products.length,
              itemBuilder: (context, i) {
                return FadeTransition(
                  opacity: controller,
                  child: _productCard(products[i]),
                );
              },
            ),
    );
  }

  Widget _productCard(Product p) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.15),
            Colors.white.withOpacity(0.05),
          ],
        ),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(Icons.image, size: 60, color: Colors.white30),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(
                  p.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Text("${p.price} DT",
                    style: const TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


/* =========================
   💬 CHAT
========================= */

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<String> messages = [];
  final TextEditingController ctrl = TextEditingController();

  void send() {
    if (ctrl.text.isNotEmpty) {
      setState(() {
        messages.add(ctrl.text);
        ctrl.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Communauté")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (_, i) =>
                  ListTile(title: Text("👤 ${messages[i]}")),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(controller: ctrl),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: send,
              )
            ],
          )
        ],
      ),
    );
  }
}
class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final name = TextEditingController();
  final desc = TextEditingController();
  final price = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Ajouter produit"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white10,
              ),
              child: const Center(
                child: Icon(Icons.add_photo_alternate,
                    color: Colors.white38, size: 50),
              ),
            ),
            const SizedBox(height: 20),
            _input("Nom du produit", name),
            _input("Description", desc),
            _input("Prix (DT)", price, isNumber: true),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.pop(
                    context,
                    Product(
                      name: name.text,
                      description: desc.text,
                      price: price.text,
                    ),
                  );
                },
                child: const Text("Ajouter"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController ctrl,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white54),
          filled: true,
          fillColor: Colors.white10,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
class Product {
  final String name;
  final String description;
  final String price;

  Product({
    required this.name,
    required this.description,
    required this.price,
  });
}


/* =========================
   📅 PLANNING
========================= */

class PlanningPage extends StatelessWidget {
  const PlanningPage({super.key});

  final Map<String, String> planning = const {
    "Lundi": "Cardio",
    "Mardi": "Musculation",
    "Mercredi": "Repos",
    "Jeudi": "Crossfit",
    "Vendredi": "Musculation",
    "Samedi": "Cardio",
    "Dimanche": "Repos",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Planning")),
      body: ListView(
        children: planning.entries
            .map(
              (e) => ListTile(
                leading: const Icon(Icons.fitness_center),
                title: Text(e.key),
                trailing: Text(e.value),
              ),
            )
            .toList(),
      ),
    );
  }
}
