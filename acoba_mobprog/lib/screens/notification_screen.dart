import 'package:flutter/material.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _names = [
    'Ryan',
    'Roben Juanatas',
    'Mia',
    'Alex',
    'Sam',
    'Ella',
    'Noah',
    'Lia',
    'Kai',
    'Sofia',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 20,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final name = _names[index % _names.length];

        return notif.Notification(
          name: name,
          post: 'Update ${index + 1}',
          description: 'Shared on Facebook.',
        );
      },
    );
  }
}