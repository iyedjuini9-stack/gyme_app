import 'package:flutter/material.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {

  final TextEditingController _controller = TextEditingController();

  final List<Map<String, dynamic>> members = [
    {"name": "Ahmed", "role": "User", "online": true},
    {"name": "Coach Hamza", "role": "Coach", "online": true},
    {"name": "Admin", "role": "Admin", "online": true},
    {"name": "Youssef", "role": "User", "online": false},
  ];

  final List<Map<String, dynamic>> messages = [
    {"sender": "Admin", "text": "Welcome to the gym community!", "me": false},
    {"sender": "Ahmed", "text": "Cardio today at 18h ?", "me": false},
    {"sender": "Me", "text": "Yes I will join 💪", "me": true},
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      appBar: AppBar(
        title: const Text("COMMUNITY"),
        backgroundColor: Colors.deepPurple,
      ),

      body: Column(
        children: [

          /// ONLINE MEMBERS
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [

                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.deepPurple,
                            child: Text(
                              member["name"][0],
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),

                          if (member["online"])
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                height: 14,
                                width: 14,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            )
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(
                        member["name"],
                        style: const TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                );
              },
            ),
          ),

          /// CHAT AREA
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListView.builder(
                itemCount: messages.length,
                itemBuilder: (context, index) {

                  final message = messages[index];

                  return Align(
                    alignment: message["me"]
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: message["me"]
                            ? Colors.deepPurple
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        message["text"],
                        style: TextStyle(
                          color: message["me"]
                              ? Colors.white
                              : Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          /// INPUT BAR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        setState(() {
                          messages.add({
                            "sender": "Me",
                            "text": _controller.text,
                            "me": true
                          });
                        });
                        _controller.clear();
                      }
                    },
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
