import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:daftare/firebase_options.dart';
import 'package:daftare/features/notifications/data/models/app_notification.dart';
import 'package:daftare/features/notifications/data/services/local_notification_service.dart';
import 'package:daftare/features/notifications/helpers/fcm_message_mapper.dart';

class FcmNotificationService {
  FcmNotificationService._();

  static final FcmNotificationService instance = FcmNotificationService._();

  void Function(AppNotification notification)? onNotificationReceived;
  void Function(String route)? onNotificationRoute;

  String? _pendingRoute;

  Future<void> initialize() async {
    await LocalNotificationService.instance.init(onRouteTapped: _openRoute);
    await FirebaseMessaging.instance.requestPermission();

    // register()/onRegistered emits the installation ID, not the FCM token, so getToken stays until the token API returns.
    // ignore: deprecated_member_use
    final token = await FirebaseMessaging.instance.getToken();
    log('FCM token: $token', name: 'FcmNotificationService');

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => _openRoute(FcmMessageMapper.fromRemoteMessage(message).route),
    );

    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _pendingRoute = FcmMessageMapper.fromRemoteMessage(initialMessage).route;
    }
  }

  /// Opens a route that arrived before the router was ready (cold start tap).
  void flushPendingRoute() {
    final route = _pendingRoute;
    final open = onNotificationRoute;
    if (route == null || open == null) return;
    _pendingRoute = null;
    open(route);
  }

  void _handleForegroundMessage(RemoteMessage message) {
    final notification = FcmMessageMapper.fromRemoteMessage(message);
    LocalNotificationService.instance.show(notification);
    onNotificationReceived?.call(notification);
  }

  void _openRoute(String? route) {
    if (route == null || route.isEmpty) return;
    final open = onNotificationRoute;
    if (open == null) {
      _pendingRoute = route;
      return;
    }
    open(route);
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalNotificationService.instance.init(onRouteTapped: (_) {});
  await LocalNotificationService.instance
      .show(FcmMessageMapper.fromRemoteMessage(message));
}
