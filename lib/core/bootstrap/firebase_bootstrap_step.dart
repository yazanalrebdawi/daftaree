import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:daftare/features/notifications/data/services/fcm_notification_service.dart';
import 'package:daftare/firebase_options.dart';

/// Push notifications are optional, so a failure is logged and the app still launches.
abstract final class FirebaseBootstrapStep {
  static Future<void> run() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      await FcmNotificationService.instance.initialize();
    } catch (error, stackTrace) {
      log(
        'Firebase setup failed',
        name: 'FirebaseBootstrapStep',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
