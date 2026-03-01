class ChatResponse {
  final String? id;
  final String? name;
  final int? unreadCount;
  final String? senderId;
  final String? recipientId;
  final String? lastMessage;
  final bool? isRecipientOnline;
  final DateTime lastMessageTime;
  final String? imageUrl;

  ChatResponse({
    required this.id, 
    required this.name, 
    required this.unreadCount, 
    required this.senderId, 
    required this.recipientId, 
    required this.lastMessage, 
    required this.isRecipientOnline, 
    required this.lastMessageTime,
    required this.imageUrl,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      id: json['id'],
      name: json['name'],
      unreadCount: json['unreadCount'],
      senderId: json['senderId'],
      recipientId: json['recipientId'],
      lastMessage: json['lastMessage'] ?? '',
      isRecipientOnline: json['isRecipientOnline'],
      lastMessageTime: json['lastMessageTime'] != null ? DateTime.parse(json['lastMessageTime']) : DateTime.now(),
      imageUrl: json['imageUrl'],
    );
  }
}