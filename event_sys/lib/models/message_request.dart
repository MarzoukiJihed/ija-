
import '../utils/constants/enums.dart';

class MessageRequest {
  final String? content;
  final String? senderId;
  final String? receiverId;
  final MessageType? type;
  final String? chatId;


  MessageRequest({
    required this.content,
    required this.senderId,
    required this.receiverId,
    required this.type,
    required this.chatId,
  });
}
