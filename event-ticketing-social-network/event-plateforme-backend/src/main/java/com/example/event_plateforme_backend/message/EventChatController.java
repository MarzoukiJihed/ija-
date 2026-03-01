package com.example.event_plateforme_backend.message;

import com.example.event_plateforme_backend.message.EventChatMessage;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserMapper;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
public class EventChatController {

    private final SimpMessagingTemplate messagingTemplate;
    private final UserMapper userMapper;

    // Client sends to /app/chat.event.{eventId}
    @MessageMapping("/chat.event.{eventId}")
    public void sendChatMessage(@Payload EventChatMessage chatMessage) {
        Long eventId = chatMessage.getEventId();
        // Broadcast to all subscribers of /topic/event.{eventId}
        messagingTemplate.convertAndSend("/topic/event." + eventId, chatMessage);
    }

    @MessageMapping("/typing.event.{eventId}")
    public void sendTypingStatus(@Payload EventChatMessage chatMessage, @DestinationVariable Long eventId) {
        messagingTemplate.convertAndSend("/topic/typing.event." + eventId, chatMessage);
    }
}