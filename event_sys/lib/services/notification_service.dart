import 'dart:developer';

import 'package:event_sys/models/notification.dart';

import '../utils/constants/api_constants.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class NotificationService {
  final String baseUrl = "http://${ApiConstants.baseUrl}/api/v1/notifications";

  // get all user notifications
  Future<List<Notification>> getAllNotifications(String token) async {
    try {
      var url = Uri.parse("$baseUrl/all");
      var response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      if (response.statusCode == 200) {
        List<dynamic> notificationsData = json.decode(response.body);
        log("Notifications: $notificationsData");
        return notificationsData.map((notification) {
          return Notification.fromJson(notification);
        }).toList();
      } else {
        log("Error fetching notifications: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<void> sendDeviceToken(String deviceToken, String userToken) async {
    await http.post(
      Uri.parse("$baseUrl/device-token"),
      headers: {
        "Authorization": "Bearer $userToken",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "deviceToken": deviceToken,
      }),
    );
  }

  
}

