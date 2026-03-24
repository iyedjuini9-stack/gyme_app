import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifPush = true;
  bool _notifEmail = false;
  bool _notifSMS = true;
  bool _darkMode = false;
  bool _autoBackup = true;
  String _selectedLang = "English";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ── HEADER ──────────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white, size: 16),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      "Settings",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [

                    // ── NOTIFICATIONS ────────────────
                    _sectionTitle("Notifications"),
                    const SizedBox(height: 10),
                    _settingsCard([
                      _toggleTile(
                        icon: Icons.notifications_outlined,
                        color: const Color(0xFF6C63FF),
                        title: "Push Notifications",
                        subtitle: "Receive app notifications",
                        value: _notifPush,
                        onChanged: (v) => setState(() => _notifPush = v),
                      ),
                      _divider(),
                      _toggleTile(
                        icon: Icons.email_outlined,
                        color: const Color(0xFF00C896),
                        title: "Email Alerts",
                        subtitle: "Get alerts via email",
                        value: _notifEmail,
                        onChanged: (v) => setState(() => _notifEmail = v),
                      ),
                      _divider(),
                      _toggleTile(
                        icon: Icons.sms_outlined,
                        color: const Color(0xFFF7931E),
                        title: "SMS Notifications",
                        subtitle: "Receive SMS alerts",
                        value: _notifSMS,
                        onChanged: (v) => setState(() => _notifSMS = v),
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ── APPEARANCE ───────────────────
                    _sectionTitle("Appearance"),
                    const SizedBox(height: 10),
                    _settingsCard([
                      _toggleTile(
                        icon: Icons.dark_mode_outlined,
                        color: const Color(0xFF1a1a2e),
                        title: "Dark Mode",
                        subtitle: "Switch to dark theme",
                        value: _darkMode,
                        onChanged: (v) => setState(() => _darkMode = v),
                      ),
                      _divider(),
                      _languageTile(),
                    ]),

                    const SizedBox(height: 20),

                    // ── DATA & SECURITY ───────────────
                    _sectionTitle("Data & Security"),
                    const SizedBox(height: 10),
                    _settingsCard([
                      _toggleTile(
                        icon: Icons.backup_outlined,
                        color: const Color(0xFF00C896),
                        title: "Auto Backup",
                        subtitle: "Backup data automatically",
                        value: _autoBackup,
                        onChanged: (v) => setState(() => _autoBackup = v),
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.lock_outline,
                        color: const Color(0xFFE91E8C),
                        title: "Change Password",
                        subtitle: "Update your password",
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.security_outlined,
                        color: const Color(0xFF6C63FF),
                        title: "Two-Factor Auth",
                        subtitle: "Add extra security layer",
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ── GYM SETTINGS ──────────────────
                    _sectionTitle("Gym Settings"),
                    const SizedBox(height: 10),
                    _settingsCard([
                      _arrowTile(
                        icon: Icons.access_time,
                        color: const Color(0xFFF7931E),
                        title: "Opening Hours",
                        subtitle: "Set gym working hours",
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.people_outline,
                        color: const Color(0xFF6C63FF),
                        title: "Capacity Limit",
                        subtitle: "Max members allowed",
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.receipt_long_outlined,
                        color: const Color(0xFF00C896),
                        title: "Subscription Plans",
                        subtitle: "Manage membership tiers",
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ── ABOUT ────────────────────────
                    _sectionTitle("About"),
                    const SizedBox(height: 10),
                    _settingsCard([
                      _arrowTile(
                        icon: Icons.info_outline,
                        color: const Color(0xFF6C63FF),
                        title: "App Version",
                        subtitle: "v1.0.0",
                        showArrow: false,
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.description_outlined,
                        color: Colors.grey,
                        title: "Terms & Conditions",
                        subtitle: "Read our terms",
                      ),
                      _divider(),
                      _arrowTile(
                        icon: Icons.privacy_tip_outlined,
                        color: Colors.grey,
                        title: "Privacy Policy",
                        subtitle: "How we handle your data",
                      ),
                    ]),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── HELPERS ────────────────────────────

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Color(0xFF6C63FF),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _toggleTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text(subtitle,
                    style: TextStyle(
                        color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch.adaptive(
              value: value,
              onChanged: onChanged,
              activeColor: const Color(0xFF6C63FF),
            ),
          ),
        ],
      ),
    );
  }

  Widget _arrowTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    bool showArrow = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text(subtitle,
                    style: TextStyle(
                        color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ),
          if (showArrow)
            Icon(Icons.arrow_forward_ios,
                size: 14, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _languageTile() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF7931E).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.language_outlined,
                color: Color(0xFFF7931E), size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Language",
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text("App display language",
                    style: TextStyle(
                        color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLang,
              style: const TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w600,
                  fontSize: 13),
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: Color(0xFF6C63FF), size: 18),
              items: ["English", "Français", "العربية"]
                  .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedLang = v!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() =>
      Divider(height: 1, indent: 68, color: Colors.grey.shade100);
}