import 'package:flutter/material.dart';

class MembersPage extends StatefulWidget {
  const MembersPage({super.key});
  @override
  State<MembersPage> createState() => _MembersPageState();
}

class _MembersPageState extends State<MembersPage> {
  String _search = "";
  String _filter = "All";

  final List<Map<String, dynamic>> members = [
    {"name": "Ahmed Ben Ali", "email": "ahmed@gym.com", "plan": "Premium", "status": "Active", "since": "Jan 2024", "avatar": "A", "color": Color(0xFF6C63FF), "phone": "+216 55 111 222"},
    {"name": "Youssef Mansour", "email": "youssef@gym.com", "plan": "Basic", "status": "Active", "since": "Mar 2024", "avatar": "Y", "color": Color(0xFF00C896), "phone": "+216 55 333 444"},
    {"name": "Mouna Trabelsi", "email": "mouna@gym.com", "plan": "Premium", "status": "Inactive", "since": "Dec 2023", "avatar": "M", "color": Color(0xFFE91E8C), "phone": "+216 55 555 666"},
    {"name": "Karim Gharbi", "email": "karim@gym.com", "plan": "VIP", "status": "Active", "since": "Feb 2024", "avatar": "K", "color": Color(0xFFF7931E), "phone": "+216 55 777 888"},
    {"name": "Rania Saidi", "email": "rania@gym.com", "plan": "Basic", "status": "Active", "since": "Apr 2024", "avatar": "R", "color": Color(0xFF2196F3), "phone": "+216 55 999 000"},
    {"name": "Sami Kouki", "email": "sami@gym.com", "plan": "Premium", "status": "Expired", "since": "Nov 2023", "avatar": "S", "color": Color(0xFF9C27B0), "phone": "+216 55 123 456"},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = members.where((m) {
      final matchSearch = (m["name"] as String).toLowerCase().contains(_search.toLowerCase());
      final matchFilter = _filter == "All" || m["status"] == _filter;
      return matchSearch && matchFilter;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: SafeArea(child: Column(children: [
        // HEADER
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Column(children: [
            Row(children: [
              GestureDetector(onTap: () => Navigator.pop(context),
                  child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87))),
              const SizedBox(width: 12),
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.people_alt, color: Color(0xFF6C63FF), size: 18)),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("Members", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("${members.length} total", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ]),
              const Spacer(),
              GestureDetector(onTap: () => _showAddSheet(context),
                  child: Container(width: 36, height: 36, decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.person_add_outlined, color: Color(0xFF6C63FF), size: 18))),
            ]),
            const SizedBox(height: 12),
            Container(height: 42, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                child: TextField(onChanged: (v) => setState(() => _search = v), style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(hintText: "Search members...", hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                        prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 18), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 12)))),
            const SizedBox(height: 10),
            SizedBox(height: 32, child: ListView(scrollDirection: Axis.horizontal, children: ["All", "Active", "Inactive", "Expired"].map((f) {
              final sel = _filter == f;
              Color c = f == "Active" ? Colors.green : f == "Inactive" ? Colors.orange : f == "Expired" ? Colors.red : const Color(0xFF6C63FF);
              return GestureDetector(onTap: () => setState(() => _filter = f),
                  child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(color: sel ? c : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: sel ? c : Colors.grey.shade200)),
                      child: Text(f, style: TextStyle(color: sel ? Colors.white : Colors.grey.shade600, fontSize: 12, fontWeight: sel ? FontWeight.w600 : FontWeight.normal))));
            }).toList())),
          ]),
        ),
        // STATS
        Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 3))]),
            child: Row(children: [
              _statChip("Active", "4", Colors.green), _vDiv(),
              _statChip("Inactive", "1", Colors.orange), _vDiv(),
              _statChip("Expired", "1", Colors.red), _vDiv(),
              _statChip("Total", "6", const Color(0xFF6C63FF)),
            ])),
        // LIST
        Expanded(child: filtered.isEmpty
            ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.person_search, size: 48, color: Colors.grey.shade300),
                const SizedBox(height: 8),
                Text("No members found", style: TextStyle(color: Colors.grey.shade400)),
              ]))
            : ListView.builder(physics: const BouncingScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: filtered.length, itemBuilder: (_, i) => _memberCard(context, filtered[i]))),
      ])),
    );
  }

  Widget _statChip(String label, String value, Color color) => Expanded(child: Column(children: [
    Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
    Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 10)),
  ]));
  Widget _vDiv() => Container(width: 1, height: 30, color: Colors.grey.shade100);

  Widget _memberCard(BuildContext context, Map m) {
    final Color color = m["color"] as Color;
    Color sc = m["status"] == "Active" ? Colors.green : m["status"] == "Inactive" ? Colors.orange : Colors.red;
    return GestureDetector(
      onTap: () => _showDetail(context, m),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 3))]),
        child: Row(children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
              child: Center(child: Text(m["avatar"], style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(m["name"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 2),
            Text(m["email"], style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
            const SizedBox(height: 4),
            Row(children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Text(m["plan"], style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600))),
              const SizedBox(width: 6),
              Text("Since ${m["since"]}", style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
            ]),
          ])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(m["status"], style: TextStyle(color: sc, fontSize: 10, fontWeight: FontWeight.w600))),
            const SizedBox(height: 8),
            Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.shade300),
          ]),
        ]),
      ),
    );
  }

  void _showDetail(BuildContext context, Map m) {
    final Color color = m["color"] as Color;
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
        builder: (_) => Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Container(width: 70, height: 70, decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
                child: Center(child: Text(m["avatar"], style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 28)))),
            const SizedBox(height: 10),
            Text(m["name"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(m["email"], style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
            const SizedBox(height: 6),
            Text(m["phone"], style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _chip("Plan", m["plan"], color),
              _chip("Status", m["status"], m["status"] == "Active" ? Colors.green : Colors.orange),
              _chip("Since", m["since"], Colors.grey),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(child: ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.edit_outlined, size: 16), label: const Text("Edit"),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.block_outlined, size: 16), label: const Text("Suspend"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
            ]),
            const SizedBox(height: 8),
          ]),
        ));
  }

  Widget _chip(String label, String value, Color color) => Column(children: [
    Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12))),
    const SizedBox(height: 4),
    Text(label, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
  ]);

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
        builder: (_) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 16),
              const Text("Add Member", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _f("Full Name", Icons.person_outline),
              const SizedBox(height: 12),
              _f("Email", Icons.email_outlined),
              const SizedBox(height: 12),
              _f("Phone", Icons.phone_outlined),
              const SizedBox(height: 20),
              SizedBox(width: double.infinity, height: 50,
                  child: ElevatedButton(onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                      child: const Text("Add Member", style: TextStyle(fontWeight: FontWeight.bold)))),
            ]),
          ),
        ));
  }

  Widget _f(String label, IconData icon) => TextField(style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon, size: 18, color: Colors.grey.shade400),
          filled: true, fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5))));
}