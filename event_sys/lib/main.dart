import 'dart:developer';

import 'package:event_sys/controllers/auth_controller.dart';
import 'package:event_sys/controllers/card_controller.dart';
import 'package:event_sys/controllers/chat_controller.dart';
import 'package:event_sys/controllers/event_chat_room_controller.dart';
import 'package:event_sys/controllers/order_controller.dart';
import 'package:event_sys/controllers/ticket_controller.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/services/notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import 'app.dart';

import 'controllers/event_controller.dart';
import 'controllers/follow_controller.dart';
import 'controllers/notification_controller.dart';
import 'features/personalization/controllers/dynamic_ui/theme_mode_controller.dart';
import 'features/root/controllers/search_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized(); // Ensure everything is initialized

  //initialize getX controller  
  Get.lazyPut(() => ThemeController(), fenix: true); // Initialize ThemeController once
  Get.lazyPut(() => AuthController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => UserController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => FollowController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => TicketController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => OrderController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => CardController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => EventController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => WebsocketController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => ChatController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => EventChatController(), fenix: true); // Initialize AuthController once
  Get.lazyPut(() => ESearchController(), fenix: true); // Initialize AuthController once

  // push notification using firebase cloud messaging
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firebaseMessaging = FirebaseMessaging.instance;

  initFCM() async {
    await firebaseMessaging.requestPermission();
    String? token = await firebaseMessaging.getToken();
    log('FCM Token: $token');
    NotificationService notificationService = NotificationService();
    FlutterSecureStorage storage = FlutterSecureStorage();
    String? userToken = await storage.read(key: 'jwt_token');
    if (userToken != null && token != null) {
      notificationService.sendDeviceToken(token, userToken);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(
      (RemoteMessage message) { },
    );

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) { },
    );

    FirebaseMessaging.onBackgroundMessage((RemoteMessage message) async { });
  }

  await initFCM();

  // init online Status
  

  runApp(const App());
}
