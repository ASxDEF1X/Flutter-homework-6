import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  final List<Map<String, String>> calls = const [
    {'name': 'Мама', 'time': 'Сегодня'},
    {'name': 'Алексей', 'time': 'Вчера'},
    {'name': 'Мария', 'time': '20 мая'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, i) {
        final call = calls[i];
        return ListTile(
          leading: CircleAvatar(
            child: Text(call['name']![0]),
          ),
          title: Text(call['name']!),
          subtitle: Text(call['time']!),
          trailing: const Icon(Icons.call_made, color: Colors.green),
        );
      },
    );
  }
}