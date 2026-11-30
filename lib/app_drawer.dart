import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'add_habit_screen.dart';
import 'personal_info_screen.dart';
import 'reports_screen.dart';

/// Hamburger menu for the Habit Tracker app.
/// Shows a greeting with the user name, the settings entries with icons,
/// the Configure, Personal Info and Reports screens, and a working Sign Out
/// that clears the saved user data.
class AppDrawer extends StatelessWidget {
  final String name;

  /// Called when the user comes back from a screen opened from the menu,
  /// so the home screen can reload the saved data.
  final VoidCallback onReturn;

  const AppDrawer({super.key, required this.name, required this.onReturn});

  void _open(BuildContext context, Widget screen) {
    final navigator = Navigator.of(context);
    navigator.pop();
    navigator
        .push(MaterialPageRoute(builder: (_) => screen))
        .then((_) => onReturn());
  }

  void _comingSoon(BuildContext context, String label) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label is not available yet')),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  Widget _item(IconData icon, String label, VoidCallback onTap) {
    return ListTile(leading: Icon(icon), title: Text(label), onTap: onTap);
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
          _item(Icons.tune, 'Configure', () => _open(context, AddHabitScreen())),
          _item(Icons.person_outline, 'Personal Info',
              () => _open(context, const PersonalInfoScreen())),
          _item(Icons.bar_chart, 'Reports',
              () => _open(context, const ReportsScreen())),
          _item(Icons.notifications_none, 'Notifications',
              () => _comingSoon(context, 'Notifications')),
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
