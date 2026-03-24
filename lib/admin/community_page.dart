import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════
//  MODELS
// ═══════════════════════════════════════════════════

class _Announcement {
  String id, sender, role, text, time;
  Color color;
  bool pinned;
  int likes;
  bool likedByMe;

  _Announcement({
    required this.id, required this.sender, required this.role,
    required this.text, required this.time, required this.color,
    this.pinned = false, this.likes = 0, this.likedByMe = false,
  });
}

class _Message {
  final String sender, text, time;
  final bool isMe;
  final Color? color;
  _Message({required this.sender, required this.text, required this.time, required this.isMe, this.color});
}

class _Conversation {
  final String id, name, role, lastMsg, time;
  final Color color;
  final int unread;
  final bool online;
  _Conversation({required this.id, required this.name, required this.role,
    required this.lastMsg, required this.time, required this.color,
    this.unread = 0, this.online = false});
}

// ═══════════════════════════════════════════════════
//  MAIN PAGE — isAdmin flag
// ═══════════════════════════════════════════════════

class CommunityPage extends StatefulWidget {
  final bool isAdmin;
  const CommunityPage({super.key, this.isAdmin = true}); // true = on est dans admin dashboard
  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tabController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: const Color(0xFF6C63FF),
                unselectedLabelColor: Colors.grey.shade400,
                indicatorColor: const Color(0xFF6C63FF),
                indicatorWeight: 2.5,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: const [
                  Tab(text: "📢  Announcements"),
                  Tab(text: "💬  Messages"),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _AnnouncementsTab(isAdmin: widget.isAdmin),
                  _MessagesTab(isAdmin: widget.isAdmin),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      color: Colors.white,
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.people, color: Color(0xFF6C63FF), size: 20),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Community", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("4 online", style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.w500)),
            ]),
          ),
          // Admin badge fi header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: const Color(0xFFE91E8C).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: const Text("👑 Admin", style: TextStyle(color: Color(0xFFE91E8C), fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
//  TAB 1 — ANNOUNCEMENTS
// ═══════════════════════════════════════════════════

class _AnnouncementsTab extends StatefulWidget {
  final bool isAdmin;
  const _AnnouncementsTab({required this.isAdmin});
  @override
  State<_AnnouncementsTab> createState() => _AnnouncementsTabState();
}

class _AnnouncementsTabState extends State<_AnnouncementsTab> {
  final List<_Announcement> _posts = [
    _Announcement(id: '1', sender: 'Admin', role: 'Admin',
      text: '🎉 Bienvenue dans notre nouvelle app GYM ! Toutes les infos ici.',
      time: '09:00', color: const Color(0xFFE91E8C), pinned: true, likes: 12),
    _Announcement(id: '2', sender: 'Coach Hamza', role: 'Coach',
      text: '💪 Séance HIIT demain à 10h30 — places limitées !',
      time: '10:15', color: const Color(0xFF00C896), likes: 7),
    _Announcement(id: '3', sender: 'Coach Mariem', role: 'Coach',
      text: '🧘 Yoga du matin tous les jours à 08:00.',
      time: '11:30', color: const Color(0xFF2196F3), likes: 5),
    _Announcement(id: '4', sender: 'Admin', role: 'Admin',
      text: '⚠️ Maintenance samedi de 14h à 16h. Merci!',
      time: 'Hier', color: const Color(0xFFE91E8C), likes: 3),
  ];

  void _showAddDialog({_Announcement? existing}) {
    final ctrl = TextEditingController(text: existing?.text ?? '');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(existing == null ? '➕ New Announcement' : '✏️ Edit Announcement',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Write your announcement...',
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.grey.shade500))),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().isEmpty) return;
              setState(() {
                if (existing != null) {
                  existing.text = ctrl.text.trim();
                } else {
                  _posts.insert(0, _Announcement(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    sender: 'Admin', role: 'Admin',
                    text: ctrl.text.trim(),
                    time: _nowTime(),
                    color: const Color(0xFFE91E8C),
                  ));
                }
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white,
              elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text(existing == null ? 'Post' : 'Save'),
          ),
        ],
      ),
    );
  }

  void _deletePost(_Announcement post) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete Announcement', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to delete this announcement?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.grey.shade500))),
          ElevatedButton(
            onPressed: () { setState(() => _posts.remove(post)); Navigator.pop(context); },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white,
                elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _nowTime() {
    final now = TimeOfDay.now();
    return "${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}";
  }

  @override
  Widget build(BuildContext context) {
    final pinned = _posts.where((p) => p.pinned).toList();
    final regular = _posts.where((p) => !p.pinned).toList();

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 80),
          children: [
            if (pinned.isNotEmpty) ...[
              _sectionLabel("📌  Pinned"),
              const SizedBox(height: 8),
              ...pinned.map((p) => _postCard(p)),
              const SizedBox(height: 16),
              _sectionLabel("📋  Recent"),
              const SizedBox(height: 8),
            ],
            ...regular.map((p) => _postCard(p)),
          ],
        ),

        // Admin FAB — zid announcement
        if (widget.isAdmin)
          Positioned(
            bottom: 16, right: 16,
            child: GestureDetector(
              onTap: () => _showAddDialog(),
              child: Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 26),
              ),
            ),
          ),
      ],
    );
  }

  Widget _sectionLabel(String text) => Text(text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 0.5));

  Widget _postCard(_Announcement post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: post.pinned ? Border.all(color: const Color(0xFF6C63FF).withOpacity(0.25)) : null,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: post.color.withOpacity(0.15), shape: BoxShape.circle),
            child: Center(child: Text(post.sender[0], style: TextStyle(color: post.color, fontWeight: FontWeight.bold, fontSize: 15))),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(post.sender, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(width: 6),
              _roleBadge(post.role, post.color),
            ]),
            Text(post.time, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
          ])),
          if (post.pinned) Icon(Icons.push_pin, size: 14, color: const Color(0xFF6C63FF).withOpacity(0.5)),

          // Admin controls — edit + delete
          if (widget.isAdmin) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => _showAddDialog(existing: post),
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.edit_outlined, size: 15, color: Colors.grey),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () => _deletePost(post),
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.delete_outline, size: 15, color: Colors.red.shade400),
              ),
            ),
          ],
        ]),

        const SizedBox(height: 10),
        Text(post.text, style: const TextStyle(fontSize: 13.5, height: 1.4)),
        const SizedBox(height: 12),

        GestureDetector(
          onTap: () => setState(() {
            if (post.likedByMe) { post.likes--; post.likedByMe = false; }
            else { post.likes++; post.likedByMe = true; }
          }),
          child: Row(children: [
            Icon(post.likedByMe ? Icons.favorite : Icons.favorite_border,
                size: 16, color: post.likedByMe ? Colors.red : Colors.grey.shade400),
            const SizedBox(width: 5),
            Text("${post.likes}", style: TextStyle(fontSize: 12,
                color: post.likedByMe ? Colors.red : Colors.grey.shade400, fontWeight: FontWeight.w600)),
          ]),
        ),
      ]),
    );
  }

  Widget _roleBadge(String role, Color color) {
    final icon = role == 'Admin' ? '👑' : role == 'Coach' ? '🏋️' : '👤';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Text("$icon $role", style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}

// ═══════════════════════════════════════════════════
//  TAB 2 — MESSAGES
// ═══════════════════════════════════════════════════

class _MessagesTab extends StatelessWidget {
  final bool isAdmin;
  const _MessagesTab({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        _sectionLabel("🌐  Public Group"),
        const SizedBox(height: 8),
        const _PublicGroupCard(),
        const SizedBox(height: 20),
        _sectionLabel("🔒  Private Messages"),
        const SizedBox(height: 8),
        _PrivateList(isAdmin: isAdmin),
      ],
    );
  }

  Widget _sectionLabel(String text) => Text(text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 0.5));
}

// ── PUBLIC GROUP CARD

class _PublicGroupCard extends StatelessWidget {
  const _PublicGroupCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const _PublicChatScreen())),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            child: Row(children: [
              const Icon(Icons.groups, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              const Expanded(child: Text("GYM Community Chat", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(10)),
                child: const Text("4 online", style: TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              _previewBubble("Coach Hamza", "Don't forget to warm up 🔥", const Color(0xFF00C896), false),
              const SizedBox(height: 6),
              _previewBubble("Me", "Yes, I'll join! 💪", null, true),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                Text("Tap to open", style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, size: 10, color: Colors.grey.shade400),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _previewBubble(String sender, String text, Color? color, bool isMe) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isMe) ...[
          Container(width: 22, height: 22,
            decoration: BoxDecoration(color: color!.withOpacity(0.15), shape: BoxShape.circle),
            child: Center(child: Text(sender[0], style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 6),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isMe ? const Color(0xFF6C63FF) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(isMe ? text : "$sender: $text",
              style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 12)),
        ),
      ],
    );
  }
}

// ── PRIVATE LIST

class _PrivateList extends StatelessWidget {
  final bool isAdmin;

  // Admin conversations: Super Admin + Coaches + Members
  static final List<_Conversation> _adminConvs = [
    _Conversation(id: 'sa', name: 'Super Admin', role: 'Super Admin', lastMsg: 'Check the monthly report...', time: '1h', color: const Color(0xFF6C63FF), unread: 1, online: true),
    _Conversation(id: 'c1', name: 'Coach Hamza', role: 'Coach', lastMsg: 'Session schedule is ready', time: '2h', color: const Color(0xFF00C896), unread: 0, online: true),
    _Conversation(id: 'c2', name: 'Coach Mariem', role: 'Coach', lastMsg: 'Yoga class confirmed ✅', time: '3h', color: const Color(0xFF2196F3), unread: 2, online: false),
    _Conversation(id: 'u1', name: 'Ahmed', role: 'Member', lastMsg: 'Question 3al abonnement...', time: 'Hier', color: const Color(0xFFF7931E), unread: 1, online: true),
    _Conversation(id: 'u2', name: 'Youssef', role: 'Member', lastMsg: 'Demande de pause sportive', time: 'Hier', color: const Color(0xFF9C27B0), unread: 0, online: false),
  ];

  const _PrivateList({required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    final convs = _adminConvs;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: convs.length,
        separatorBuilder: (_, __) => Divider(height: 1, indent: 68, color: Colors.grey.shade100),
        itemBuilder: (context, i) {
          final c = convs[i];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _PrivateChatScreen(conv: c))),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(children: [
                Stack(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(color: c.color.withOpacity(0.15), shape: BoxShape.circle),
                    child: Center(child: Text(c.name[0], style: TextStyle(color: c.color, fontWeight: FontWeight.bold, fontSize: 18))),
                  ),
                  if (c.online)
                    Positioned(bottom: 1, right: 1,
                      child: Container(width: 11, height: 11,
                        decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
                ]),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 6),
                    _roleBadge(c.role, c.color),
                  ]),
                  const SizedBox(height: 2),
                  Text(c.lastMsg, style: TextStyle(color: Colors.grey.shade400, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                ])),
                const SizedBox(width: 8),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(c.time, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
                  const SizedBox(height: 4),
                  if (c.unread > 0)
                    Container(
                      width: 20, height: 20,
                      decoration: const BoxDecoration(color: Color(0xFF6C63FF), shape: BoxShape.circle),
                      child: Center(child: Text("${c.unread}", style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                    ),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }

  Widget _roleBadge(String role, Color color) {
    String icon;
    if (role == 'Super Admin') icon = '⭐';
    else if (role == 'Coach') icon = '🏋️';
    else icon = '👤';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
      child: Text("$icon $role", style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w600)),
    );
  }
}

// ═══════════════════════════════════════════════════
//  PUBLIC CHAT SCREEN
// ═══════════════════════════════════════════════════

class _PublicChatScreen extends StatefulWidget {
  const _PublicChatScreen();
  @override
  State<_PublicChatScreen> createState() => _PublicChatScreenState();
}

class _PublicChatScreenState extends State<_PublicChatScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<_Message> _messages = [
    _Message(sender: 'Admin', text: 'Welcome to the gym community! 💪', time: '09:00', isMe: false, color: const Color(0xFFE91E8C)),
    _Message(sender: 'Ahmed', text: 'Cardio session today at 18h?', time: '09:05', isMe: false, color: const Color(0xFF6C63FF)),
    _Message(sender: 'Me', text: "Yes, I'll join! 💪", time: '09:07', isMe: true),
    _Message(sender: 'Coach Hamza', text: "Don't forget to warm up properly 🔥", time: '09:10', isMe: false, color: const Color(0xFF00C896)),
  ];

  void _send() {
    if (_ctrl.text.trim().isEmpty) return;
    final now = TimeOfDay.now();
    final t = "${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}";
    setState(() => _messages.add(_Message(sender: 'Me', text: _ctrl.text.trim(), time: t, isMe: true)));
    _ctrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(children: [
          Container(width: 36, height: 36,
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]), shape: BoxShape.circle),
            child: const Icon(Icons.groups, color: Colors.white, size: 18)),
          const SizedBox(width: 10),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("GYM Community", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text("4 online", style: TextStyle(fontSize: 11, color: Colors.green, fontWeight: FontWeight.w500)),
          ]),
        ]),
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            itemCount: _messages.length,
            itemBuilder: (_, i) => _bubble(_messages[i]),
          ),
        ),
        _inputBar("Message to everyone..."),
      ]),
    );
  }

  Widget _bubble(_Message msg) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!msg.isMe) ...[
            Container(width: 30, height: 30,
              decoration: BoxDecoration(color: msg.color!.withOpacity(0.15), shape: BoxShape.circle),
              child: Center(child: Text(msg.sender[0], style: TextStyle(color: msg.color, fontWeight: FontWeight.bold, fontSize: 12)))),
            const SizedBox(width: 6),
          ],
          Column(crossAxisAlignment: msg.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
            if (!msg.isMe)
              Padding(padding: const EdgeInsets.only(left: 4, bottom: 3),
                child: Text(msg.sender, style: TextStyle(fontSize: 11, color: Colors.grey.shade500, fontWeight: FontWeight.w600))),
            Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.65),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: msg.isMe ? const Color(0xFF6C63FF) : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16), topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(msg.isMe ? 16 : 4),
                  bottomRight: Radius.circular(msg.isMe ? 4 : 16),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: Text(msg.text, style: TextStyle(color: msg.isMe ? Colors.white : Colors.black87, fontSize: 14)),
            ),
            Padding(padding: const EdgeInsets.only(top: 3, left: 4, right: 4),
              child: Text(msg.time, style: TextStyle(fontSize: 10, color: Colors.grey.shade400))),
          ]),
        ],
      ),
    );
  }

  Widget _inputBar(String hint) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      color: Colors.white,
      child: Row(children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade200)),
            child: TextField(
              controller: _ctrl,
              onSubmitted: (_) => _send(),
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: _send,
          child: Container(
            width: 42, height: 42,
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]), borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════════════
//  PRIVATE CHAT SCREEN
// ═══════════════════════════════════════════════════

class _PrivateChatScreen extends StatefulWidget {
  final _Conversation conv;
  const _PrivateChatScreen({required this.conv});
  @override
  State<_PrivateChatScreen> createState() => _PrivateChatScreenState();
}

class _PrivateChatScreenState extends State<_PrivateChatScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final ScrollController _scroll = ScrollController();

  late List<_Message> _messages;

  @override
  void initState() {
    super.initState();
    // Data hardcoded — swap ma3 Firebase imba3ed (1 collection per conversation)
    final Map<String, List<_Message>> data = {
      'sa': [
        _Message(sender: 'Super Admin', text: 'Salam! Check the monthly revenue report.', time: '08:00', isMe: false, color: const Color(0xFF6C63FF)),
        _Message(sender: 'Me', text: 'Wafi, nchouflou tawa!', time: '08:05', isMe: true),
        _Message(sender: 'Super Admin', text: 'Also we need to review the subscription plans.', time: '1h', isMe: false, color: const Color(0xFF6C63FF)),
      ],
      'c1': [
        _Message(sender: 'Coach Hamza', text: 'Admin, schedule mte3 el jum3a wadhiha?', time: '09:00', isMe: false, color: const Color(0xFF00C896)),
        _Message(sender: 'Me', text: 'Eh, HIIT 10h30 w Cardio 18h.', time: '09:05', isMe: true),
        _Message(sender: 'Coach Hamza', text: 'Session schedule is ready ✅', time: '2h', isMe: false, color: const Color(0xFF00C896)),
      ],
      'c2': [
        _Message(sender: 'Coach Mariem', text: 'Yoga class ghda mwaffqa?', time: '10:00', isMe: false, color: const Color(0xFF2196F3)),
        _Message(sender: 'Me', text: 'Oui confirmed!', time: '10:02', isMe: true),
        _Message(sender: 'Coach Mariem', text: 'Yoga class confirmed ✅', time: '3h', isMe: false, color: const Color(0xFF2196F3)),
      ],
      'u1': [
        _Message(sender: 'Ahmed', text: 'Salam admin, abonnement mte3i yntehi', time: 'Hier', isMe: false, color: const Color(0xFFF7931E)),
        _Message(sender: 'Me', text: 'Salam Ahmed! Ynajem ytjaddad directement fil app.', time: 'Hier', isMe: true),
        _Message(sender: 'Ahmed', text: 'Question 3al abonnement...', time: 'Hier', isMe: false, color: const Color(0xFFF7931E)),
      ],
      'u2': [
        _Message(sender: 'Youssef', text: 'Salam, nhb na3mel pause sportive jum3a.', time: 'Hier', isMe: false, color: const Color(0xFF9C27B0)),
        _Message(sender: 'Me', text: 'Mwafq, nbadlo el statut mte3ak.', time: 'Hier', isMe: true),
      ],
    };
    _messages = data[widget.conv.id] ?? [];
  }

  void _send() {
    if (_ctrl.text.trim().isEmpty) return;
    final now = TimeOfDay.now();
    final t = "${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}";
    setState(() => _messages.add(_Message(sender: 'Me', text: _ctrl.text.trim(), time: t, isMe: true)));
    _ctrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final c = widget.conv;
    String roleIcon;
    if (c.role == 'Super Admin') roleIcon = '⭐';
    else if (c.role == 'Coach') roleIcon = '🏋️';
    else roleIcon = '👤';

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(children: [
          Stack(children: [
            Container(width: 36, height: 36,
              decoration: BoxDecoration(color: c.color.withOpacity(0.15), shape: BoxShape.circle),
              child: Center(child: Text(c.name[0], style: TextStyle(color: c.color, fontWeight: FontWeight.bold, fontSize: 16)))),
            if (c.online)
              Positioned(bottom: 1, right: 1,
                child: Container(width: 10, height: 10,
                  decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)))),
          ]),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(c.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text(c.online ? 'Online' : 'Offline', style: TextStyle(fontSize: 11, color: c.online ? Colors.green : Colors.grey.shade400)),
          ]),
        ]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: c.color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Text("$roleIcon ${c.role}", style: TextStyle(color: c.color, fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
      body: Column(children: [
        // Private lock banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          color: Colors.grey.shade50,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.lock, size: 12, color: Colors.grey.shade400),
            const SizedBox(width: 4),
            Text("Private conversation — visible only to you & ${c.name}",
                style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            itemCount: _messages.length,
            itemBuilder: (_, i) => _bubble(_messages[i], c),
          ),
        ),
        _inputBar("Message to ${c.name}..."),
      ]),
    );
  }

  Widget _bubble(_Message msg, _Conversation c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!msg.isMe) ...[
            Container(width: 30, height: 30,
              decoration: BoxDecoration(color: c.color.withOpacity(0.15), shape: BoxShape.circle),
              child: Center(child: Text(c.name[0], style: TextStyle(color: c.color, fontWeight: FontWeight.bold, fontSize: 12)))),
            const SizedBox(width: 6),
          ],
          Column(crossAxisAlignment: msg.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
            Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.65),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: msg.isMe ? const Color(0xFF6C63FF) : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16), topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(msg.isMe ? 16 : 4),
                  bottomRight: Radius.circular(msg.isMe ? 4 : 16),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: Text(msg.text, style: TextStyle(color: msg.isMe ? Colors.white : Colors.black87, fontSize: 14)),
            ),
            Padding(padding: const EdgeInsets.only(top: 3, left: 4, right: 4),
              child: Text(msg.time, style: TextStyle(fontSize: 10, color: Colors.grey.shade400))),
          ]),
        ],
      ),
    );
  }

  Widget _inputBar(String hint) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      color: Colors.white,
      child: Row(children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade200)),
            child: TextField(
              controller: _ctrl,
              onSubmitted: (_) => _send(),
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: _send,
          child: Container(
            width: 42, height: 42,
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]), borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
          ),
        ),
      ]),
    );
  }
}