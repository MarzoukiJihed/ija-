package com.example.event_plateforme_backend.chatBot;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ChatBotRepository extends JpaRepository<ChatBotQuestionAnswer, Long> {


    ChatBotQuestionAnswer findByQuestionAndEventId_EventId(String question, Long eventId);


    List<ChatBotQuestionAnswer> findAllByEventId_EventId(Long eventId);
}
