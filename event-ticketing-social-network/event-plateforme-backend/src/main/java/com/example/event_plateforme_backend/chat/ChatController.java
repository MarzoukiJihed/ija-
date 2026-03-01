package com.example.event_plateforme_backend.chat;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.user.User;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("chats")
@RequiredArgsConstructor
public class ChatController {
    private final ChatService chatService;

    @PostMapping
    public ResponseEntity<String> createChat(
            @RequestParam(name = "sender-id") Long senderId,
            @RequestParam(name = "recipient-id") Long recipientId
    ) {
        return ResponseEntity.ok(chatService.createChat(senderId, recipientId));
    }

    @GetMapping("/private")
    public ResponseEntity<List<ChatResponse>> getPrivateChats(
            @AuthenticationPrincipal User authenticatedUser
    ) {
        return ResponseEntity.ok(chatService.getChatsByReceiverId(authenticatedUser));
    }
}
