import 'package:flutter/material.dart';
import 'package:flutter_homework_06/chatsPage.dart';
import 'appDrawer.dart';
import 'callPage.dart';
import 'contactPage.dart';

class HomePage extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const HomePage({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  final pages = const [
    ChatsPage(),
    CallsPage(),
    ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Telegram')),
      drawer: AppDrawer(
        toggleTheme: widget.toggleTheme,
        isDark: widget.isDark,
      ),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Контакты'),
        ],
      ),
    );
  }
}