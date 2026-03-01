class Notification {
  final int? id;
  final String? topic;
  final String? content;
  final DateTime? timestamp;
  final bool? isRead;

  Notification({
    this.id,
    this.topic,
    this.content,
    this.timestamp,
    this.isRead,
  });

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'] as int?,
      topic: json['topic'] as String?,
      content: json['content'] as String?,
      timestamp: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      isRead: json['read'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'read': isRead,
    };
  }
}