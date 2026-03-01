package com.example.event_plateforme_backend.chat;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.exception.UserNotFoundException;
import com.example.event_plateforme_backend.notification.NotificationMessage;
import com.example.event_plateforme_backend.notification.NotificationService;
import com.example.event_plateforme_backend.notification.NotificationType;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ChatService {

    private final ChatRepository chatRepository;
    private final UserRepository userRepository;
    private final NotificationService notificationService;
    private final ChatMapper chatMapper;

    @Transactional(readOnly = true)
    public List<ChatResponse> getChatsByReceiverId(User authenticatedUser) {
        final Long authenticatedUserId = authenticatedUser.getId();
        return chatRepository
                .findChatsBySenderId(authenticatedUserId.toString()).stream()
                .map(c -> chatMapper.toChatResponse(c, authenticatedUserId)).toList();
    }

    public String createChat(Long senderId, Long recipientId) {
        Optional<Chat> existingChat = chatRepository
                .findChatByReceiverAndSender(
                        senderId.toString(), recipientId.toString()
                );

        if (existingChat.isPresent()) {
            return existingChat.get().getId();
        }

        User sender = userRepository.findById(senderId).orElseThrow(
                () -> new UserNotFoundException("sender not found")
        );

        User recipient = userRepository.findById(recipientId).orElseThrow(
                () -> new UserNotFoundException("recipient not found")
        );

        Chat chat = new Chat();
        chat.setSender(sender);
        chat.setRecipient(recipient);
        Chat savedChat = chatRepository.save(chat);
        /*notificationService.sendNotification(
                recipient.getId(),
                NotificationMessage.builder()
                        .type(NotificationType.NEW_MESSAGE)
                        .topic(recipient.fullName())
                        .content("welcome to the chat")
                        .build()
        );*/
        return chat.getId();
    }
}
