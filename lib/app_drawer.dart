import 'package:flutter/material.dart';

/// Hamburger menu for the Habit Tracker app.
/// The entries are the foundation for the settings screens and do not
/// perform any action yet.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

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
              children: const [
                Icon(Icons.task_alt, color: Colors.white, size: 40),
                SizedBox(height: 8),
                Text(
                  'Habitt',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.tune),
            title: Text('Configure'),
          ),
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Personal Info'),
          ),
          const ListTile(
            leading: Icon(Icons.bar_chart),
            title: Text('Reports'),
          ),
          const ListTile(
            leading: Icon(Icons.notifications_none),
            title: Text('Notifications'),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
