import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/common/styles/notification_description_textstyle.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/models/notification.dart' as notification_model;
import 'package:event_sys/services/notification_service.dart';
import 'package:event_sys/utils/constants/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import 'package:stomp_dart_client/stomp_dart_client.dart';

import '../utils/constants/colors.dart';

class WebsocketController extends GetxController {
  late StompClient stompClient;
  final NotificationService notificationService = NotificationService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  var notifications = <notification_model.Notification>[].obs;
  var isLoading = false.obs;

  void connect() {
    String? token;
    stompClient = StompClient(
      config: StompConfig.sockJS(
        beforeConnect: () async {
          token = await storage.read(key: 'jwt_token');
        },
        webSocketConnectHeaders: {
          'Authorization': 'Bearer ${token ?? ''}',
        },
        url: 'http://${ApiConstants.baseUrl}/api/v1/ws', // your server IP
        onConnect: (frame) => onConnectCallBack(frame),
        onWebSocketError: (error) {
          log('WebSocket error: $error');
        },
        onStompError: (frame) {
          log('Stomp error: ${frame.headers}');
        },
        onUnhandledFrame: (frame) {
          log('Unhandled frame: ${frame.headers}');
        },
        onUnhandledMessage: (message) {
          log('Unhandled message: ${message.body}');
        },
        onUnhandledReceipt: (receipt) {
          log('Unhandled receipt: ${receipt.headers}');
        },
      ),
    );
    stompClient.activate();
  }
  void onConnectCallBack(StompFrame frame) {
    log('Connected to WebSocket');
    if (Get.find<UserController>().me.value != null) {
      String userId = Get.find<UserController>().me.value!.id.toString();
      stompClient.subscribe(
        destination: '/user/$userId/notifications',
        callback: (StompFrame frame) {
          final jsonData = jsonDecode(frame.body!);
          log('User $userId Received message: ${jsonData['content']}');
          Get.snackbar(
            jsonData['topic'],
            '',
            messageText: StyledAsteriskText(
              text: jsonData['content'],
              normalStyle: Theme.of(Get.context!).textTheme.bodyMedium,
              boldStyle: Theme.of(Get.context!).textTheme.titleMedium,
            ),
            backgroundColor: EColors.primary,
            colorText: EColors.white,
            duration: const Duration(seconds: 3),
            snackPosition: SnackPosition.TOP,
          );
          notifications.add(
            notification_model.Notification.fromJson(jsonData),
          );
        },
      );
      
      stompClient.subscribe(
        destination: '/user/$userId/creator-status',
        callback: (StompFrame frame) async {
          if (jsonDecode(frame.body!) == "GRANTED") {
            // log smth to make sure there is success

            // Update the user's roles locally by fetching the latest user data from the backend
            await Future.delayed(const Duration(milliseconds: 1000));
            await Get.find<UserController>().getMyDetails();
            log('User $userId Received message: ${frame.body}');
            // Optionally, you can setState or update Rx variables to trigger UI changes
          }

        },
      );




      } else {
        log('User not found, cannot subscribe to notifications.');
      }
  }
  
  Future<void> getAllNotifications() async {
    isLoading.value = true;
    String? token = await storage.read(key: 'jwt_token');
    try {
      var response = await notificationService.getAllNotifications(token!);
      if (notifications.isEmpty) {
        notifications.value = response;
      }
      log('Fetched ${response.length} notifications');
    } catch (e) {
      log('Error fetching notifications: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // online status using websocket
  void updateOnlineStatus(String status) async {
    String? token = await storage.read(key: 'jwt_token');
    stompClient.send(
      destination: '/user/${Get.find<UserController>().me.value!.id}/status',
      body: jsonEncode({'status': status}),
      headers: {
        'Authorization': 'Bearer ${token ?? ''}',
      },
    );
  }

  void disconnect() {
    stompClient.deactivate();
  }

  @override
  void onInit() {
    ever(Get.find<UserController>().me, (user) {
      if (user != null) {
        connect(); // Connect only after user is loaded
        getAllNotifications();
      }
    });
    super.onInit();
  }

  @override
  void onClose() {
    disconnect();
    super.onClose();
  }
}