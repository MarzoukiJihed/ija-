package com.example.event_plateforme_backend.chatBot;

import com.example.event_plateforme_backend.event.Event;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import lombok.*;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatBotQuestionAnswer {

    @Id
    private Long id;
    private String question;
    private String answer;
    @ManyToOne
    @JoinColumn(name = "event_id")
    private Event eventId;
}
