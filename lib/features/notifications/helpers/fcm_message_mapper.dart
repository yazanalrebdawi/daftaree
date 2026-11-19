import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:daftare/features/notifications/data/models/app_notification.dart';
import 'package:daftare/features/notifications/helpers/notification_type.dart';

abstract final class FcmMessageMapper {
  static AppNotification fromRemoteMessage(RemoteMessage message) {
    final data = message.data.map((key, value) => MapEntry(key, '$value'));
    final receivedAt = message.sentTime ?? DateTime.now();

    return AppNotification(
      id: data['notification_id'] ??
          message.messageId ??
          receivedAt.microsecondsSinceEpoch.toString(),
      title: message.notification?.title ?? data['title'] ?? '',
      body: message.notification?.body ?? data['body'] ?? '',
      type: NotificationType.fromName(data['type']),
      receivedAt: receivedAt,
      route: data['route'],
      imageUrl: data['image_url'] ?? message.notification?.android?.imageUrl,
      data: data,
    );
  }
}
