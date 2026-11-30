import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Hamburger menu for the Habit Tracker app.
/// Shows a greeting with the user name, the settings entries with icons
/// and a working Sign Out that clears the saved user data.
class AppDrawer extends StatelessWidget {
  final String name;

  const AppDrawer({super.key, required this.name});

  void _comingSoon(BuildContext context, String label) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label screen comes in the next lab')),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  Widget _item(BuildContext context, IconData icon, String label) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => _comingSoon(context, label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue.shade700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(Icons.task_alt, color: Colors.white, size: 40),
                const SizedBox(height: 8),
                const Text(
                  'Habitt',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Hello, ${name.isNotEmpty ? name : 'there'}!',
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
          _item(context, Icons.tune, 'Configure'),
          _item(context, Icons.person_outline, 'Personal Info'),
          _item(context, Icons.bar_chart, 'Reports'),
          _item(context, Icons.notifications_none, 'Notifications'),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: () => _signOut(context),
          ),
        ],
      ),
    );
  }
}
