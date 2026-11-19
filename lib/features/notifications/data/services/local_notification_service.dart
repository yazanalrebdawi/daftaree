import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/notifications/data/models/app_notification.dart';

class LocalNotificationService {
  LocalNotificationService._();

  static final LocalNotificationService instance = LocalNotificationService._();

  static const _channelId = 'daftare_general';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init({required void Function(String route) onRouteTapped}) async {
    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final route = response.payload;
        if (route != null && route.isNotEmpty) onRouteTapped(route);
      },
    );

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelId,
        AppStrings.notificationChannelName,
        importance: Importance.high,
      ),
    );
  }

  Future<void> show(AppNotification notification) {
    return _plugin.show(
      notification.id.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          AppStrings.notificationChannelName,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      payload: notification.route,
    );
  }
}
