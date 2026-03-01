package com.example.event_plateforme_backend.payment;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.event.EventRequest;
import com.example.event_plateforme_backend.user.User;
import org.apache.tomcat.util.net.openssl.ciphers.Authentication;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("payment")
public class PaymentController {
    private final PaymentService paymentService;
    private final PaymentRepository paymentRepository;

    public PaymentController(PaymentService paymentService,
                             PaymentRepository paymentRepository) {
        this.paymentService = paymentService;
        this.paymentRepository = paymentRepository;
    }


    @PostMapping("/saveCard")
    public ResponseEntity<CardResponse> createEvent(@RequestBody CardRequest cardRequest, @AuthenticationPrincipal User owner) {
        CardResponse card = paymentService.saveCard(cardRequest, owner.getEmail());
        return ResponseEntity.ok().body(card);
    }

    @GetMapping("/getMyCards")
    public ResponseEntity<List<CardResponse>> getMyCards(@AuthenticationPrincipal User owner) {
        String userEmail = owner.getUsername();
        List<CardResponse> cards = paymentService.getMyCards(userEmail);
        return ResponseEntity.ok().body(cards);
    }

    @GetMapping("/getCards/active")
    public ResponseEntity<List<CardResponse>> getActiveCards(@AuthenticationPrincipal User owner) {

        List<CardResponse> cards = paymentService.getActiveCards(owner.getEmail());
        return ResponseEntity.ok().body(cards);
    }

    @DeleteMapping("/deleteCard/{cardId}")
    public ResponseEntity<String> deleteCard(@PathVariable Long cardId) {
        Card card = paymentRepository.findById(cardId).orElseThrow(
                () -> new RuntimeException("card not found")
        );
        paymentService.deleteCard(card.getCardId());
        return ResponseEntity.ok().body("card deleted successfully");
    }

    @GetMapping("/getCard/{cardId}")
    public ResponseEntity<CardResponse> getCard(@PathVariable Long cardId) {
        Card card = paymentRepository.findById(cardId).orElseThrow(
                () -> new RuntimeException("card not found")
        );
        CardResponse cardResponse = new CardResponse();
        cardResponse.setCardId(card.getCardId());
        cardResponse.setCardNumber(card.getCardNumber());
        cardResponse.setExpirationDate(card.getExpirationDate());
        cardResponse.setCvv(card.getCvv());
        return ResponseEntity.ok().body(cardResponse);
    }
}
/*
* assm3ni 7ot l button adhyka ba3d may3ml save thezzek ll liste des cards bech akkek ysir reload direct
*
* okey mrigl*/