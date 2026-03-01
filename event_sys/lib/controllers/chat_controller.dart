

import 'dart:developer';

import 'package:event_sys/models/chat_response.dart';
import 'package:event_sys/models/user.dart';
import 'package:event_sys/services/chat_service.dart';
import 'package:event_sys/services/user_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../models/message_response.dart';
import '../services/message_service.dart';

class ChatController extends GetxController {
  final ChatService chatService = ChatService();
  final MessageService messageService = MessageService();
  final UserService userService = UserService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  var sender = Rxn<User>();
  var receiver = Rxn<User>();
  var chats = <ChatResponse>[].obs;
  var createdOrSelectedChat = ''.obs;
  var messages = <MessageResponse>[].obs;
  RxList<Map<String, dynamic>> questionAnswerList = RxList<Map<String, dynamic>>([]);

  Future<void> createChat(String senderId, String recipientId) async {
    String? token = await storage.read(key: 'jwt_token');
    createdOrSelectedChat.value = await chatService.createChat(token!, senderId, recipientId);
    log('Chat created with ID: ${createdOrSelectedChat.value}');
  }

  Future<void> getAllChats() async {
    String? token = await storage.read(key: 'jwt_token');
    var response = await chatService.getAllChats(token!);
    if (response.isNotEmpty) {
      chats.value = response.where((chat) => chat.lastMessage!.isNotEmpty).toList();
    } else {
      chats.value = [];
    }
  }
  
  Future<void> getAllMessagesByChatId(String chatId) async {
    String? token = await storage.read(key: 'jwt_token');
    var response = await messageService.getAllMessagesByChatId(token!, chatId);
    if (response.isNotEmpty) {
      messages.value = response;
    } else {
      messages.value = [];
    }
  }

  Future<void> sendMessage(String chatId, String content, String senderId, String receiverId) async {
    String? token = await storage.read(key: 'jwt_token');
    final isSent =await messageService.createMessage(token!, chatId, senderId, receiverId, content);
    if (isSent) {
      log('Message sent');
    } else {
      log('Failed to send message');
    }
    await getAllMessagesByChatId(chatId);
  }

  Future<void> setMessagesToSeen(String chatId) async {
    String? token = await storage.read(key: 'jwt_token');
    final response = await messageService.setMessagesToSeen(token!, chatId);
    if (response) {
      log('Messages set to seen');
      await getAllMessagesByChatId(createdOrSelectedChat.value);
    }
  }

  // get sender and receiver from chat response
  // User? getSender() {
  //   final meId = Get.find<UserController>().me.value?.id.toString();
  //   if (meId == null || createdOrSelectedChat.value == null) return null;

  //   return createdOrSelectedChat.value!.senderId == meId
  //       ? Get.find<UserController>().me.value
  //       : Get.find<UserController>().user.value;
  // }


  // User? getReceiver() {
  //   final meId = Get.find<UserController>().me.value?.id.toString();
  //   if (meId == null || createdOrSelectedChat.value == null) return null;

  //   return createdOrSelectedChat.value!.senderId == meId
  //       ? Get.find<UserController>().user.value
  //       : Get.find<UserController>().me.value;
  // }
  // -- for chatbot --

  // send question answer to database to use it in the chatbot later
  Future<void> addQuestionAnswerToDB(String question, String answer, String eventId ) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      var response = await chatService.saveQuestionAnswer(token, question, answer, eventId);

      if (response) {
        log("Question and answer added successfully");
      } else {
        log("Failed to add question and answer");
      }
    } catch (e) {
      log("Error fetching event tickets: $e");
    }
  }

  //  get all questions and answers from chatbot
  //  Future<void> getAllQuestionsAndAnswers(String eventId) async {
  //    String? token = await storage.read(key: 'jwt_token');
  //    final response = await chatService.getAllQuestionsAndAnswers(token!);
  //    if (response.isNotEmpty) {
  //      questionAnswerList.value = response;
  //    }
  //  }

  @override
  void onInit() async {
    super.onInit(); // should be called first
    await getAllChats();

    if (createdOrSelectedChat.value.isNotEmpty == true) {
      await getAllMessagesByChatId(createdOrSelectedChat.value);
    }
  }

}
