import 'dart:developer'; 

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'dart:convert';

import '../utils/constants/api_constants.dart';

class EventChatController extends GetxController {
  var eventId = ''.obs;
  var username = ''.obs;

  final FlutterSecureStorage storage = const FlutterSecureStorage();
  String? token = '';
  late StompClient stompClient;
  var messages = <types.TextMessage>[].obs;
  bool isSubscribed = false;
  bool isConnected = false;
  var typingUsers = <String>[].obs;


  void connect() {

    isSubscribed = true;
    isConnected = true;

    stompClient = StompClient(
      config: StompConfig.sockJS( 
        beforeConnect: () async {
          token = await storage.read(key: 'jwt_token');
        },
        webSocketConnectHeaders: {
          'Authorization': 'Bearer ${token ?? ''}',
        },
        url: 'http://${ApiConstants.baseUrl}/api/v1/ws', // your server IP
        onConnect: (frame) => onConnect(frame),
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

  void onConnect(StompFrame frame) {
    
    final topic = '/topic/event.${eventId.value}';
    
    final typingTopic = '/topic/typing.event.${eventId.value}';


    stompClient.subscribe(
      destination: typingTopic,
      callback: (frame) {
        if (frame.body != null) {
          final data = jsonDecode(frame.body!);
          final String user = data['sender'];
          
          // Prevent self-indication
          if (user == username.value) return;

          // Add to typing users list with timer to remove after delay
          if (!typingUsers.contains(user)) {
            typingUsers.add(user);
            Future.delayed(Duration(seconds: 2), () {
              typingUsers.remove(user);
              typingUsers.refresh();
            });
          }
        }
      },
    );

    stompClient.subscribe(
      destination: topic,
      callback: (StompFrame frame) {
        if (frame.body != null) {
          final data = jsonDecode(frame.body!);
          messages.insert(
            0,
            types.TextMessage(
              author: types.User(id: data['sender'] ?? "unknown", firstName: data['sender'] ?? "unknown"),
              createdAt: DateTime.parse(data['timestamp']).millisecondsSinceEpoch,
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              text: data['content'] ?? "",
            ),
          );
        }
      },
    );
  }

  void sendTypingSignal() {
    final typingMessage = {
      "eventId": int.parse(eventId.value),
      "sender": username.value,
      "timestamp": DateTime.now().toIso8601String(),
    };
    stompClient.send(
      destination: '/app/typing.event.${eventId.value}',
      body: jsonEncode(typingMessage),
    );
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    final chatMessage = {
      "eventId": int.parse(eventId.value),
      "sender": username.value,
      "content": text,
      "timestamp": DateTime.now().toIso8601String(),
    };
    stompClient.send(
      destination: '/app/chat.event.${eventId.value}',
      body: jsonEncode(chatMessage),
    );
  }

  @override
  void onClose() {
    if (stompClient.connected) {
      stompClient.deactivate();
    }
    isSubscribed = false;
    super.onClose();
  } 


}