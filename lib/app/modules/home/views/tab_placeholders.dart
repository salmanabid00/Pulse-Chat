import 'package:flutter/material.dart';
import '../../../../core/values/colors.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final notifications = [
      {'title': 'New Message', 'body': 'Alice sent you a photo', 'time': '2m ago'},
      {'title': 'Group Update', 'body': 'Bob added you to "Weekend Trip"', 'time': '1h ago'},
      {'title': 'System', 'body': 'Welcome to Pulse Chat!', 'time': '1d ago'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final n = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.surface,
              child: Icon(Icons.notifications, color: AppColors.primary),
            ),
            title: Text(n['title']!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: Text(n['body']!, style: TextStyle(color: Colors.grey)),
            trailing: Text(n['time']!, style: TextStyle(color: Colors.grey, fontSize: 12)),
          );
        },
      ),
    );
  }
}
