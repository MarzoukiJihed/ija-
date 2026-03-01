package com.example.event_plateforme_backend.message;

import com.example.event_plateforme_backend.chat.Chat;
import com.example.event_plateforme_backend.chat.ChatRepository;
import com.example.event_plateforme_backend.notification.Notification;
import com.example.event_plateforme_backend.notification.NotificationMessage;
import com.example.event_plateforme_backend.notification.NotificationService;
import com.example.event_plateforme_backend.notification.NotificationType;
import com.example.event_plateforme_backend.user.User;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.Principal;
import java.util.List;

import static com.example.event_plateforme_backend.message.MessageState.SEEN;
import static com.example.event_plateforme_backend.message.MessageState.SENT;
import static com.example.event_plateforme_backend.notification.NotificationType.NEW_MESSAGE;

@Service
@RequiredArgsConstructor
public class MessageService {
    private final MessageRepository messageRepository;
    private final MessageMapper messageMapper;
    private final ChatRepository chatRepository;
    private final NotificationService notificationService;

    public void saveMessage(MessageRequest messageRequest) {
        Chat chat = chatRepository.findById(messageRequest.getChatId())
                .orElseThrow(() -> new RuntimeException("Chat not found"));
        Message message = Message.builder()
                .content(messageRequest.getContent())
                .chat(chat)
                .senderId(messageRequest.getSenderId())
                .receiverId(messageRequest.getReceiverId())
                .type(messageRequest.getType())
                .state(SENT)
                .build();

        messageRepository.save(message);

        NotificationMessage notification = NotificationMessage.builder()
                .chatId(chat.getId())
                .messageType(messageRequest.getType())
                .content(messageRequest.getContent())
                .topic("New Message")
                .senderId(messageRequest.getSenderId())
                .receiverId(messageRequest.getReceiverId())
                .type(NEW_MESSAGE)
                .chatName(chat.getChatName(message.getSenderId()))
                .build();


    }

    public List<MessageResponse> findChatMessages(String chatId) {
        return messageRepository.findAllByChatIdOrderByCreatedAtDesc(chatId)
                .stream()
                .map(messageMapper::toMessageResponse)
                .toList();
    }

    @Transactional
    public void setMessagesToSeen(String chatId, User user) {
        Chat chat = chatRepository.findById(chatId)
                .orElseThrow(() -> new EntityNotFoundException("Chat Not Found"));

        final String recipientId = getRecipientId(chat, user);

        messageRepository.updateMessagesStateByChatId(chat.getId(), SEEN);

        NotificationMessage notification = NotificationMessage.builder()
                .chatId(chat.getId())
                .type(NotificationType.SEEN)
                .senderId(user.getId().toString())
                .receiverId(recipientId)
                .build();
        notificationService.sendNotification(
                Long.parseLong(recipientId),
                notification
        );

    }

    private String getRecipientId(Chat chat, User user) {
        if (chat.getSender().getId().equals(user.getId())) {
            return chat.getRecipient().getId().toString();
        } else {
            return chat.getSender().getId().toString();
        }
    }

    private String getSenderId(Chat chat, User user) {
        if (chat.getSender().getId().equals(user.getId())) {
            return chat.getSender().getId().toString();
        } else {
            return chat.getRecipient().getId().toString();
        }
    }

}
