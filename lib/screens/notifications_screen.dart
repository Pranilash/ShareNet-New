import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Example notifications data
    final notifications = [
      {
        'title': 'Item Request',
        'subtitle': 'John requested your "Bicycle"',
        'icon': Icons.request_page,
        'time': '2 min ago',
      },
      {
        'title': 'Reminder',
        'subtitle': 'Return "Book" to Sarah',
        'icon': Icons.notifications_active,
        'time': '1 hr ago',
      },
      {
        'title': 'New Message',
        'subtitle': 'Anna sent you a message',
        'icon': Icons.chat,
        'time': 'Yesterday',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: notifications.length,
            separatorBuilder: (_, __) => Divider(),
            itemBuilder: (context, index) {
              final n = notifications[index];
              return ListTile(
                leading: Icon(n['icon'] as IconData, color: theme.colorScheme.primary),
                title: Text(n['title'] as String, style: theme.textTheme.titleMedium),
                subtitle: Text(n['subtitle'] as String),
                trailing: Text(n['time'] as String, style: theme.textTheme.bodySmall),
                onTap: () {
                  // TODO: Navigate to relevant screen or show details
                },
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.feed), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home');
              break;
            case 1:
              // Already on Notifications
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/feed');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/chat');
              break;
            case 4:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
