import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:infise_apps/main.dart';

class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;
  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();

    final fCMToken = await _firebaseMessaging.getToken();
    initPushNotifications();
    debugPrint(fCMToken);
  }

  Future<void> handleBackgroundMessage(RemoteMessage? message) async {
    if (message == null) return;

    navigatorKey.currentState
        ?.pushNamed('/notification_screen', arguments: message);
  }

  Future initPushNotifications() async {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then(handleBackgroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(handleBackgroundMessage);
  }
}
