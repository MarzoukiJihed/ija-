import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/models/message_response.dart';
import 'package:event_sys/utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class MessageService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/messages';

  Future<List<MessageResponse>> getAllMessagesByChatId(String token, String chatId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/chat/$chatId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    log(response.body);
    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => MessageResponse.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load messages');
    }
  }

  Future<bool> createMessage(String token, String chatId, String senderId, String receiverId, String content) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'content': content,
        'senderId' : senderId,
        'receiverId' : receiverId,
        'chatId' : chatId,
        'type' : 'TEXT',
      }),
    );
    log("sender is :$senderId reciever is : $receiverId" );

    return response.statusCode == 201;
  }

  Future<bool> setMessagesToSeen(String token, String chatId) async {
      final response = await http.patch(
        Uri.parse('$baseUrl?chat-id=$chatId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    return response.statusCode == 202;
    }
}