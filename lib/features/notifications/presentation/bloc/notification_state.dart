import 'package:equatable/equatable.dart';
import 'package:daftare/features/notifications/data/models/app_notification.dart';

class NotificationState extends Equatable {
  const NotificationState({this.notifications = const []});

  final List<AppNotification> notifications;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  @override
  List<Object?> get props => [notifications];
}
