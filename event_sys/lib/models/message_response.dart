import 'dart:typed_data';

class MessageResponse {
  final int? id;
  final String content;
  final String type;
  final String state;
  final String senderId;
  final String receiverId;
  final DateTime createdAt;
  final Uint8List? media;

  MessageResponse({
    this.id, 
    required this.content, 
    required this.type, 
    required this.state, 
    required this.senderId, 
    required this.receiverId, 
    required this.createdAt, 
    required this.media
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(
      id: json['id'],
      content: json['content'],
      type: json['type'],
      state: json['state'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      createdAt: DateTime.parse(json['createdAt']),
      media: json['media'] != null ? Uint8List.fromList(json['media']) : null,
    );
  }
}