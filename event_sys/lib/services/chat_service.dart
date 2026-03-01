import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/models/chat_response.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class ChatService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/chats';
  final String baseUrlChatBot = 'http://${ApiConstants.baseUrl}/api/v1/chat-bot';
  

  Future<String> createChat(String token, String senderId, String recipientId) async {
    var url = Uri.parse('$baseUrl?sender-id=$senderId&recipient-id=$recipientId');
    var response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      var json = response.body;
      return json;
    } else {
      log("Failed to create chat");
      throw Exception('Failed to create chat');
    }
  }  
  
  Future<List<ChatResponse>> getAllChats(String token) async {
    var url = Uri.parse("$baseUrl/private");
    var response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      var json = response.body;
      var data = jsonDecode(json);
      List<dynamic> chatList = data as List<dynamic>;
      return chatList.map((chat) => ChatResponse.fromJson(chat)).toList();
    } else {
      throw Exception('Failed to fetch chats');
    }
  }


  Future <bool> saveQuestionAnswer(String token ,String question, String answer , String eventId) async {
    final url = Uri.parse('$baseUrlChatBot/save');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        "Authorization": "Bearer $token"
      },
      body: jsonEncode({
        'eventId': eventId,
        'question': question,
        'answer': answer,
      }),
    );

    return response.statusCode == 200;
  }

  //get an answer from the chatbot
  Future<String> getAnswer(String question, String eventId) async {
    final url = Uri.parse('$baseUrlChatBot/answer?eventId=$eventId&question=$question');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['answer'];
    } else {
      throw Exception('Failed to get answer');
    }
  }


}