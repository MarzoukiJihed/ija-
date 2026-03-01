package com.example.event_plateforme_backend.message;

import com.example.event_plateforme_backend.user.UserResponse;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class EventChatMessage {
    private Long eventId;         // The event this message belongs to
    private String sender;          // User object representing the sender
    private String content;       // Message body
    private String timestamp;     // Optionally, a timestamp
}
