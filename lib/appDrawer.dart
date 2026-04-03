import 'package:flutter/material.dart';
import 'settingsPage.dart';

class AppDrawer extends StatelessWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const AppDrawer({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    const telegramBlue = Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding: const EdgeInsets.all(16),
            color: telegramBlue,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 34, color: telegramBlue),
                ),
                SizedBox(height: 12),
                Text(
                  'Давыдов Руслан',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  '+996 555 555 555',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.chat),
            title: const Text('Чаты'),
            onTap: () => Navigator.pop(context),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Настройки'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),

          SwitchListTile(
            value: isDark,
            onChanged: toggleTheme,
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Тёмная тема'),
          ),
        ],
      ),
    );
  }
}