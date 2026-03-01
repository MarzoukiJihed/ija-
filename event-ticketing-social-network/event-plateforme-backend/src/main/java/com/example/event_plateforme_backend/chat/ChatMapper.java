package com.example.event_plateforme_backend.chat;

import com.example.event_plateforme_backend.utils.ImageUtils;
import org.springframework.stereotype.Service;

import java.security.Principal;

@Service
public class ChatMapper {
    public ChatResponse toChatResponse(Chat chat, Long senderId) {
        return ChatResponse.builder()
                .id(chat.getId())
                .name(chat.getChatName(senderId.toString()))
                .imageUrl(chat.getChatImage(senderId.toString()))
                .unreadCount(chat.getUnreadMessagesCount(senderId.toString()))
                .lastMessage(chat.getLastMessage())
                .lastMessageTime(chat.getLastMessageTime())
                .isRecipientOnline(chat.getRecipient().isUserOnline())
                .senderId(chat.getSender().getId().toString())
                .recipientId(chat.getRecipient().getId().toString())
                .build();
    }
}
