package com.example.event_plateforme_backend.chatBot;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatBotResponse {
    private String question;
    private String answer;
}
