import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../core/constants/app_constants.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Handling background FCM message: ${message.messageId}');
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      NotificationSettings settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      debugPrint('FCM permission status: ${settings.authorizationStatus}');

      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const InitializationSettings initializationSettings =
          InitializationSettings(android: initializationSettingsAndroid);

      await _localNotifications.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (details) {
          debugPrint('Local notification tapped: ${details.payload}');
        },
      );

      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'brewora_high_importance_channel',
        'Brewora Notifications',
        description:
            'High importance channel for order updates and brew alerts.',
        importance: Importance.high,
      );

      await _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);

      // Foreground Message Handler
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint(
          'Received foreground FCM message: ${message.notification?.title}',
        );
        final notification = message.notification;
        if (notification != null) {
          _showNotification(
            id: notification.hashCode,
            title: notification.title ?? 'Brewora Alert',
            body: notification.body ?? '',
          );
        }
      });

      // Retrieve FCM Registration Token
      final token = await _messaging.getToken();
      if (token != null) {
        debugPrint('FCM Registration Token: $token');
      }

      // Token Refresh Listener
      _messaging.onTokenRefresh.listen((newToken) {
        debugPrint('FCM Token Refreshed: $newToken');
      });

      _isInitialized = true;
    } catch (e) {
      debugPrint('Notification initialization error: $e');
    }
  }

  Future<void> _showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'brewora_high_importance_channel',
          'Brewora Notifications',
          channelDescription:
              'High importance channel for order updates and brew alerts.',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(id, title, body, details);
  }

  Future<void> showOrderConfirmationNotification({
    required String orderId,
    required int total,
  }) async {
    final shortId = orderId.length > 8
        ? orderId.substring(orderId.length - 8)
        : orderId;
    final formattedTotal = AppConstants.formatCurrency(total);

    await _showNotification(
      id: orderId.hashCode,
      title: 'Order Placed Successfully! (#$shortId)',
      body:
          'Your Brewora order of $formattedTotal has been received. Thank you for choosing Brewora!',
    );
  }

  Future<String?> getFcmToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      debugPrint('Error retrieving FCM token: $e');
      return null;
    }
  }
}
