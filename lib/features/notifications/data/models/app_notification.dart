import 'package:equatable/equatable.dart';
import 'package:daftare/features/notifications/helpers/notification_type.dart';

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.receivedAt,
    this.route,
    this.imageUrl,
    this.data = const {},
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime receivedAt;
  final String? route;
  final String? imageUrl;
  final Map<String, String> data;
  final bool isRead;

  AppNotification markedAsRead() {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      type: type,
      receivedAt: receivedAt,
      route: route,
      imageUrl: imageUrl,
      data: data,
      isRead: true,
    );
  }

  @override
  List<Object?> get props =>
      [id, title, body, type, receivedAt, route, imageUrl, data, isRead];
}
