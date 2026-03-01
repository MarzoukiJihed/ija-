package com.example.event_plateforme_backend.chatBot;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatBotRequest {
    private String question;
    private String answer;
    private Long eventId;
}
