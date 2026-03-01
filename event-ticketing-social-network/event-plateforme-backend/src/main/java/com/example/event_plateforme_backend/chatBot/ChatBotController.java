package com.example.event_plateforme_backend.chatBot;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/chat-bot")
@RequiredArgsConstructor
public class ChatBotController {

    private final ChatBotService chatBotService;

    // Endpoints for question and answer workflow //
    @PostMapping("/save")
    public ResponseEntity<?> saveQuestionAnswer(@RequestBody ChatBotRequest request) {
        // Implement logic to save the question and answer to the database
        return ResponseEntity.ok(chatBotService.saveQuestionAnswer(request));
    }

    @GetMapping("/answer")
    public ResponseEntity<?> answerQuestion(@RequestParam Long eventId, @RequestParam String question) {
        // Implement logic to retrieve the answer from the database based on the question
        return ResponseEntity.ok(chatBotService.answerQuestion(question, eventId));
    }

    @GetMapping("/{eventId}/all")
    public ResponseEntity<List<ChatBotResponse>> getAllQuestionsAndAnswersByEventId(@PathVariable Long eventId) {
        return ResponseEntity.ok(chatBotService.getAllQuestionsAndAnswersByEventId(eventId));
    }

}
