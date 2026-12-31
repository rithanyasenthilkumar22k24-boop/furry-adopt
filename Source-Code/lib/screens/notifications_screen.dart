import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final service = NotificationService.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) {
          final items = service.notifications;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (!service.permissionGranted)
                Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  color: scheme.secondaryContainer,
                  child: ListTile(
                    leading: Icon(Icons.notifications_active_outlined, color: scheme.secondary),
                    title: const Text('Enable Push Notifications'),
                    subtitle: const Text('Allow Android & browser alerts for adoption updates.'),
                    trailing: FilledButton(
                      onPressed: service.requestPermission,
                      child: const Text('Allow'),
                    ),
                  ),
                ),
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: Text('No notifications yet.')),
                )
              else
                ...items.map(
                  (n) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Icon(
                        n.isRead ? Icons.notifications_none_rounded : Icons.notifications_rounded,
                        color: n.isRead ? scheme.onSurfaceVariant : scheme.primary,
                      ),
                      title: Text(
                        n.title,
                        style: TextStyle(
                          fontWeight: n.isRead ? FontWeight.w500 : FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(n.body),
                      onTap: () => service.markAsRead(n.id),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
