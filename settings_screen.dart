import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dark = false, _notif = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A7C7E),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '⚙ Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF4A7C7E),
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white30,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Nusrat Jahan Rubaiya',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'CSE · 63rd Batch',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white70),
                  ),
                  child: const Text('Edit Profile →'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'ACCOUNT',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                _card([
                  _tile(
                    Icons.person_outline,
                    const Color(0xFF3D5AF1),
                    'My Profile',
                    'View & edit your info',
                  ),
                  _tile(
                    Icons.visibility_outlined,
                    const Color(0xFFE53E3E),
                    'Privacy',
                    'Manage permissions',
                  ),
                  _tile(
                    Icons.security,
                    const Color(0xFF2E9E5B),
                    'Security',
                    'Password & 2FA',
                    last: true,
                  ),
                ]),
                const SizedBox(height: 20),
                const Text(
                  'PREFERENCES',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                _card([
                  _switchTile(
                    Icons.dark_mode_outlined,
                    const Color(0xFF8B5CF6),
                    'Dark Mode',
                    _dark,
                    (v) => setState(() => _dark = v),
                  ),
                  const Divider(height: 1, indent: 56),
                  _switchTile(
                    Icons.notifications_outlined,
                    const Color(0xFFFF9500),
                    'Notifications',
                    _notif,
                    (v) => setState(() => _notif = v),
                  ),
                  const Divider(height: 1, indent: 56),
                  _tile(
                    Icons.language,
                    const Color(0xFF2E9E5B),
                    'Language',
                    'Bangla',
                    last: true,
                  ),
                ]),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout),
                  label: const Text(
                    'Log Out',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE53E3E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(List<Widget> children) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 6)],
    ),
    child: Column(children: children),
  );

  Widget _tile(
    IconData icon,
    Color color,
    String title,
    String sub, {
    bool last = false,
  }) => Column(
    children: [
      ListTile(
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {},
      ),
      if (!last) const Divider(height: 1, indent: 56),
    ],
  );

  Widget _switchTile(
    IconData icon,
    Color color,
    String title,
    bool val,
    Function(bool) onChanged,
  ) => ListTile(
    leading: CircleAvatar(
      radius: 18,
      backgroundColor: color.withOpacity(0.1),
      child: Icon(icon, color: color, size: 20),
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
    trailing: Switch(
      value: val,
      onChanged: onChanged,
      activeColor: const Color(0xFF3D5AF1),
    ),
  );
}
