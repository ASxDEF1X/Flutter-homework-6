import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  final List<Map<String, String>> chats = const [
    {'name': 'Медер Байке', 'msg': 'Урок начнётся 19:00', 'time': '1 минуту назад'},
    {'name': 'Алексей', 'msg': 'Привет! Как дела?', 'time': '12:30'},
    {'name': 'Flutter Group', 'msg': 'Новое задание 👨‍💻', 'time': '11:15'},
    {'name': 'Мама', 'msg': 'Позвони мне', 'time': '10:02'},
    {'name': 'Telegram', 'msg': 'Обновление приложения', 'time': 'Вчера'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, i) {
        final chat = chats[i];
        return ListTile(
          leading: CircleAvatar(
            child: Text(chat['name']![0]),
          ),
          title: Text(chat['name']!),
          subtitle: Text(chat['msg']!),
          trailing: Text(chat['time']!),
        );
      },
    );
  }
}