package com.example.event_plateforme_backend.notification;

import com.example.event_plateforme_backend.message.MessageType;
import lombok.*;

import java.util.Map;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class NotificationMessage {
    // for simple notifications
    private NotificationType type;
    private String topic;
    private String content;

    // for chat notifications
    private String chatId;
    private String senderId;
    private String receiverId;
    private String chatName;
    private MessageType messageType;

    // for firebase push notifications
    private String title;
    private String body;
    private String recipientToken;
    private String image;
    private Map<String, String> data;
}
