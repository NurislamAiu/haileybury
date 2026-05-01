import 'package:flutter/material.dart';
import 'login_page.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);
const kSoftGrey = Color(0xFFF5F7F9);

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSoftGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNavy),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: kNavy,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _SettingsSection(
            title: 'Account',
            tiles: [
              _SettingsTile(icon: Icons.person_outline, title: 'Profile Information'),
              _SettingsTile(icon: Icons.lock_outline, title: 'Password & Security'),
            ],
          ),
          _SettingsSection(
            title: 'Preferences',
            tiles: [
              _SettingsTile(icon: Icons.notifications_none, title: 'Notifications'),
              _SettingsTile(icon: Icons.language, title: 'Language', trailingText: 'English'),
              _SettingsTile(icon: Icons.dark_mode_outlined, title: 'Appearance', trailingText: 'System'),
            ],
          ),
          _SettingsSection(
            title: 'Support',
            tiles: [
              _SettingsTile(icon: Icons.help_outline, title: 'Help Center'),
              _SettingsTile(icon: Icons.info_outline, title: 'About the App'),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.red[700],
                elevation: 0,
                side: BorderSide(color: Colors.red[200]!),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Log Out', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> tiles;

  const _SettingsSection({required this.title, required this.tiles});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: kNavy.withOpacity(0.5),
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black.withOpacity(0.05)),
          ),
          child: Column(
            children: tiles,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;

  const _SettingsTile({required this.icon, required this.title, this.trailingText});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kNavy.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: kNavy, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500, color: kNavy, fontSize: 15),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(
              trailingText!,
              style: TextStyle(color: kNavy.withOpacity(0.5), fontSize: 13),
            ),
          if (trailingText != null) const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: kNavy.withOpacity(0.3), size: 20),
        ],
      ),
      onTap: () {},
    );
  }
}
