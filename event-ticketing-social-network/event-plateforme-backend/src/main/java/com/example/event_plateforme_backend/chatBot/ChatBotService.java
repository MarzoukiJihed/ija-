package com.example.event_plateforme_backend.chatBot;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.event.EventRepository;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ChatBotService {

    private final ChatBotRepository chatBotRepository;
    private final EventRepository eventRepository;

    // Save question and answer workflow //
    public String saveQuestionAnswer(ChatBotRequest request) {

        Event event = eventRepository.findById(request.getEventId()).orElseThrow(
                () -> new RuntimeException("Event not found")
        );

        ChatBotQuestionAnswer chatBotQuestionAnswer = ChatBotQuestionAnswer.builder()
                .eventId(event)
                .question(request.getQuestion())
                .answer(request.getAnswer())
                .build();

        event.getChatBotQuestionAnswer().add(chatBotQuestionAnswer);

        chatBotRepository.save(chatBotQuestionAnswer);
        eventRepository.save(event);
        return "Question and answer saved successfully";
    }

    public ChatBotResponse answerQuestion(String question, Long eventId) {

        ChatBotQuestionAnswer chatBotQuestionAnswer = chatBotRepository.findByQuestionAndEventId_EventId(question, eventId);


        // Implement logic to retrieve the answer from the database based on the question
        return ChatBotResponse.builder()
                .question(chatBotQuestionAnswer.getQuestion())
                .answer(chatBotQuestionAnswer.getAnswer())
                .build();
    }

    // get all questions and answers by event id
    public List<ChatBotResponse> getAllQuestionsAndAnswersByEventId(Long eventId) {
        return chatBotRepository.findAllByEventId_EventId(eventId)
                .stream().map(
                        chatBotQuestionAnswer -> ChatBotResponse.builder()
                                .question(chatBotQuestionAnswer.getQuestion())
                                .answer(chatBotQuestionAnswer.getAnswer())
                                .build()
                ).toList();
    }

}
