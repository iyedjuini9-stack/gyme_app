import 'package:flutter/material.dart';

class LiveGymPage extends StatelessWidget {
  const LiveGymPage({super.key});

  @override
  Widget build(BuildContext context) {
    int peopleCount = 58;
    int coachCount = 4;
    int capacity = 120;

    double percent = peopleCount / capacity;

    return Scaffold(
      appBar: AppBar(
        title: const Text("LIVE GYM STATUS"),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: const Color(0xfff5f6fa),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// CIRCLE OCCUPANCY
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: percent,
                          strokeWidth: 12,
                          backgroundColor: Colors.grey.shade300,
                          color: percent > 0.7
                              ? Colors.red
                              : percent > 0.4
                                  ? Colors.orange
                                  : Colors.green,
                        ),
                        Text(
                          "${(percent * 100).toInt()}%",
                          style: const TextStyle(
                              fontSize: 28, fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Gym Occupancy",
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// PEOPLE + COACHES
            Row(
              children: [

                /// PEOPLE CARD
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => const PeopleList(),
                      );
                    },
                    child: statCard(
                        Icons.people, "People in Gym", "$peopleCount"),
                  ),
                ),

                const SizedBox(width: 12),

                /// COACHES CARD
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => const CoachList(),
                      );
                    },
                    child: statCard(Icons.fitness_center,
                        "Available Coaches", "$coachCount"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// PEAK TIME
            infoCard("Peak Hour", "18:00 - 20:00"),

            const SizedBox(height: 12),

            infoCard("Max Capacity", "$capacity"),

            const SizedBox(height: 12),

            infoCard("Last Update", "2 min ago"),
          ],
        ),
      ),
    );
  }

  Widget statCard(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: Colors.deepPurple),
          const SizedBox(height: 10),
          Text(title, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(value,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget infoCard(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}

/// LISTE PEOPLE
class PeopleList extends StatelessWidget {
  const PeopleList({super.key});

  @override
  Widget build(BuildContext context) {
    final people = [
      "Ahmed",
      "Youssef",
      "Karim",
      "Ali",
      "Mouna",
      "Sami",
      "Rania",
      "Omar",
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      height: 300,
      child: Column(
        children: [
          const Text("People in Gym",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Expanded(
            child: ListView.builder(
              itemCount: people.length,
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.person),
                title: Text(people[i]),
              ),
            ),
          )
        ],
      ),
    );
  }
}

/// LISTE COACHES
class CoachList extends StatelessWidget {
  const CoachList({super.key});

  @override
  Widget build(BuildContext context) {
    final coaches = [
      "Coach Hamza",
      "Coach Ali",
      "Coach Mariem",
      "Coach Nader",
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      height: 300,
      child: Column(
        children: [
          const Text("Available Coaches",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Expanded(
            child: ListView.builder(
              itemCount: coaches.length,
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.fitness_center),
                title: Text(coaches[i]),
              ),
            ),
          )
        ],
      ),
    );
  }
}
