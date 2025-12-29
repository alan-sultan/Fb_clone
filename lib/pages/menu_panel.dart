import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:facebook_clone/helpers/auth_box.dart';
import 'login_view.dart';

class MenuPanel extends StatefulWidget {
  const MenuPanel({super.key});

  @override
  State<MenuPanel> createState() => _MenuPanelState();
}

class _MenuPanelState extends State<MenuPanel> {
  final AuthBox _authBox = AuthBox();
  bool _helpOpen = false;
  bool _settingsOpen = false;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Container(
      color: Colors.grey[100],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Menu', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.blueGrey,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.displayName ?? 'Facebook User', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Text('See your profile', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const Divider(height: 32),
            const Text('Shortcuts', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _menuCard(Icons.history, 'Memories', Colors.blue),
                _menuCard(Icons.bookmark, 'Saved', Colors.purple),
                _menuCard(Icons.groups, 'Groups', Colors.blue),
                _menuCard(Icons.ondemand_video, 'Video', Colors.blue),
                _menuCard(Icons.storefront, 'Marketplace', Colors.blue),
                _menuCard(Icons.people, 'Friends', Colors.blue),
                _menuCard(Icons.event, 'Events', Colors.red),
                _menuCard(Icons.settings, 'Settings', Colors.grey),
              ],
            ),
            const SizedBox(height: 20),
            _toggleTile(
              icon: Icons.help,
              title: 'Help & Support',
              open: _helpOpen,
              body: 'Visit the Help Center or report a problem.',
              onTap: () {
                setState(() {
                  _helpOpen = !_helpOpen;
                });
              },
            ),
            _toggleTile(
              icon: Icons.settings,
              title: 'Settings & Privacy',
              open: _settingsOpen,
              body: 'Manage account settings, privacy, and preferences.',
              onTap: () {
                setState(() {
                  _settingsOpen = !_settingsOpen;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await _authBox.signOut();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginView()),
                    (route) => false,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                minimumSize: const Size(double.infinity, 50),
                elevation: 0,
              ),
              child: const Text('Log Out', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(IconData icon, String label, Color color) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 2),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _toggleTile({
    required IconData icon,
    required String title,
    required bool open,
    required String body,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          ListTile(
            leading: Icon(icon, color: Colors.grey),
            title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: Icon(open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
            onTap: onTap,
          ),
          if (open)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(body, style: const TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}
