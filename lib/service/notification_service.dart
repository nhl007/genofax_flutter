import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:genofax_flutter/repository/auth_repository.dart';
import 'package:genofax_flutter/utils/error_reporter.dart';

class NotificationServices {
  static const String _defaultChannelId = 'genofax_default';
  static const String _defaultChannelName = 'Genofax notifications';

  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  final List<StreamSubscription<dynamic>> _subscriptions =
      <StreamSubscription<dynamic>>[];

  bool _localNotificationsReady = false;

  Future<void> initLocalNotifications(BuildContext context) async {
    if (_localNotificationsReady) return;

    const InitializationSettings settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (context.mounted) openDashboard(context);
      },
    );
    _localNotificationsReady = true;
  }

  void firebaseInit(BuildContext context) {
    _subscriptions.add(
      FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
        if (Platform.isIOS) {
          await foregroundMessage();
          return;
        }
        if (Platform.isAndroid) {
          // Android does not surface notifications while the app is in the
          // foreground, so they are re-raised locally.
          if (context.mounted) await initLocalNotifications(context);
          await showNotification(message);
        }
      }),
    );
  }

  Future<void> requestNotificationPermission() async {
    try {
      await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carPlay: true,
        criticalAlert: true,
        provisional: true,
        sound: true,
      );
    } catch (error, stackTrace) {
      await reportError(error, stackTrace, reason: 'FCM permission request');
    }
  }

  Future<void> showNotification(RemoteMessage message) async {
    final RemoteNotification? notification = message.notification;
    if (notification == null) return;

    final String channelId =
        notification.android?.channelId ?? _defaultChannelId;

    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      channelId,
      channelId == _defaultChannelId ? _defaultChannelName : channelId,
      channelDescription: 'Genofax default notifications',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      ticker: 'ticker',
      sound: const RawResourceAndroidNotificationSound('jetsons_doorbell'),
    );

    const DarwinNotificationDetails darwinDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(android: androidDetails, iOS: darwinDetails),
    );
  }

  /// Returns the FCM registration token, or null when it is not yet available.
  ///
  /// On Apple platforms `getToken()` throws until APNS has handed back its own
  /// token, so that is awaited first.
  Future<String?> getDeviceToken() async {
    try {
      if (Platform.isIOS || Platform.isMacOS) {
        final String? apnsToken = await _awaitApnsToken();
        if (apnsToken == null) return null;
      }
      return await messaging.getToken();
    } catch (error, stackTrace) {
      await reportError(error, stackTrace, reason: 'FCM getToken');
      return null;
    }
  }

  Future<String?> _awaitApnsToken() async {
    for (int attempt = 0; attempt < 10; attempt++) {
      final String? token = await messaging.getAPNSToken();
      if (token != null) return token;
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    debugPrint('APNS token unavailable; skipping FCM registration this launch');
    return null;
  }

  /// Keeps the backend in step with rotated tokens. Previously the listener
  /// logged the new token and dropped it, so push stopped working silently
  /// whenever Firebase reissued one.
  void listenForTokenRefresh() {
    _subscriptions.add(
      messaging.onTokenRefresh.listen((String token) async {
        await saveToken(token);
      }),
    );
  }

  Future<void> saveToken(String token) async {
    if (token.isEmpty) return;
    try {
      await AuthRepository().saveFcmToken(token: token);
    } catch (error, stackTrace) {
      await reportError(error, stackTrace, reason: 'POST /user/store/token');
    }
  }

  Future<void> setupInteractMessage(BuildContext context) async {
    final RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null && context.mounted) {
      openDashboard(context);
    }

    _subscriptions.add(
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        if (context.mounted) openDashboard(context);
      }),
    );
  }

  /// Every payload currently routes to the dashboard, which is the first route.
  /// Pushing MainPage again stacked a second copy with its own controllers.
  void openDashboard(BuildContext context) {
    Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
  }

  Future<void> foregroundMessage() async {
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> dispose() async {
    for (final StreamSubscription<dynamic> subscription in _subscriptions) {
      await subscription.cancel();
    }
    _subscriptions.clear();
  }
}
