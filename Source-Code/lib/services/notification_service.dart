import 'package:material_ui/material_ui.dart';

import '../models/app_notification.dart';

/// Notifications service supporting in-app status updates and ready for
/// Firebase Cloud Messaging (Android permissions & Web browser notifications).
class NotificationService extends ChangeNotifier {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  bool _permissionGranted = false;
  final List<AppNotification> _notifications = [
    AppNotification(
      id: 'notif-welcome',
      userId: 'demo-user',
      title: 'Welcome to FurryAdopt',
      body: 'Enable notifications to get instant adoption status updates.',
      createdAt: DateTime(2026, 12, 30),
    ),
  ];

  bool get permissionGranted => _permissionGranted;
  List<AppNotification> get notifications => List<AppNotification>.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<bool> requestPermission() async {
    // On Android 13+/Web, delegate to FirebaseMessaging.instance.requestPermission()
    _permissionGranted = true;
    notifyListeners();
    return _permissionGranted;
  }

  void notifyRequestSubmitted({
    required String userId,
    required String requestId,
    required String dogName,
  }) {
    _notifications.insert(
      0,
      AppNotification(
        id: 'notif-${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        title: 'Adoption Request Submitted',
        body: 'Your request ($requestId) for $dogName is now Pending review.',
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void notifyStatusUpdated({
    required String userId,
    required String requestId,
    required String dogName,
    required String status,
  }) {
    _notifications.insert(
      0,
      AppNotification(
        id: 'notif-${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        title: 'Request $status',
        body: 'Your adoption request ($requestId) for $dogName is now $status.',
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void markAsRead(String id) {
    final idx = _notifications.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    final n = _notifications[idx];
    _notifications[idx] = AppNotification(
      id: n.id,
      userId: n.userId,
      title: n.title,
      body: n.body,
      createdAt: n.createdAt,
      isRead: true,
    );
    notifyListeners();
  }
}
