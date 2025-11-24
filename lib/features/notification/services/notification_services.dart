import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../main.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Flag to prevent duplicate notifications
  bool isNotificationAlreadyShown = false;
  Future<void> initialize() async {
    log("[DEBUG] Initializing Firebase...");
    await Firebase.initializeApp();
    log("[DEBUG] Firebase initialized.");
    log("[DEBUG] Initializing local notifications...");
    await _initializeLocalNotifications();
    log("[DEBUG] Setting up foreground notification handler...");
    setupForegroundNotificationHandler();
    log("[DEBUG] Setting up background notification handler...");
    _setupBackgroundNotificationHandler();
    log("[DEBUG] Setting up token refresh handler...");
    _setupTokenRefreshHandler();
    log("[DEBUG] Handling notifications in terminated state...");
    _handleTerminatedNotification();
    log("[DEBUG] Notification service initialization complete.");
  }

  Future<void> requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    log("[DEBUG] Notification permission status: ${settings.authorizationStatus}");
    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      log("[DEBUG] User declined or has not accepted permissions.");
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    log("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        log("[DEBUG] Notification tapped: ${response.payload}");
        _handleNotificationTap(response);
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log("[DEBUG] Foreground notification received: ${message.data}");
      // Only show manual notification if the message does NOT already have a "notification" payload

      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      if (notification != null &&
          android != null &&
          (notification.title?.isNotEmpty ?? false) &&
          (notification.body?.isNotEmpty ?? false)) {
        showNotification({
          "title": notification.title!,
          "body": notification.body!,
        });
      } else {
        log("[DEBUG] Notification missing title or body, skipping display.");
      }
    });
  }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }

  Future<void> showNotification(Map<String, dynamic> message) async {
    log("[DEBUG] New Notification Received: $message");
    // Retrieve user session from local storage

    // Skip notification if title or body is missing or empty
    final String? messageTitle = message['title'];
    final String? messageContent = message['body'];

    if (messageTitle == null ||
        messageTitle.isEmpty ||
        messageContent == null ||
        messageContent.isEmpty) {
      log("[DEBUG] Notification title or body empty, not showing notification.");
      return;
    }

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'default_channel',
      'Default',
      channelDescription: 'Default notification channel',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: "default",
    );
    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      messageTitle,
      messageContent,
      notificationDetails,
    );
  }

  void _handleNotificationTap(NotificationResponse response) {
    log("[DEBUG] Handling notification tap...");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNotificationScreen();
    });
  }

  void _navigateToNotificationScreen() {
    final context = navigatorKey.currentContext;
    if (context != null) {
      log("[DEBUG] Navigating to the notification screen.");
      // Get.to(NotificationDetails());
    } else {
      log("[DEBUG] Navigator context is null, cannot navigate.");
    }
  }

  Future<String> getToken() async {
    String token = await _firebaseMessaging.getToken() ?? '';
    log("[DEBUG] FCM Token retrieved: $token");
    return token;
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      log("[DEBUG] Token refreshed: $newToken");
    });
  }

  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        log("[DEBUG] Notification opened from terminated state: ${message.data}");
        _navigateToNotificationScreen();
      }
    });
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log("[DEBUG] Background notification received: ${message.messageId}");
}
