package com.example.event_plateforme_backend.payment;

import com.example.event_plateforme_backend.exception.UserNotFoundException;
import com.example.event_plateforme_backend.order.Order;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

@Service
public class PaymentService {
    private final PaymentRepository paymentRepository;
    private final UserRepository userRepository;

    public PaymentService(PaymentRepository paymentRepository, UserRepository userRepository) {
        this.paymentRepository = paymentRepository;
        this.userRepository = userRepository;
    }


    public CardResponse saveCard(CardRequest cardRequest, String userEmail) {
        User owner = userRepository.findByEmail(userEmail).orElseThrow(
                () -> new UserNotFoundException("user not found")
        );
        Card card = null;
        if (paymentRepository.findCardByCardNumber(cardRequest.getCardNumber()).isPresent()) {
            throw new RuntimeException("card already exists");
        } else if (
                (cardRequest.getCardNumber() == null && cardRequest.getCardNumber().isEmpty()) ||
                (cardRequest.getExpirationDate() == null &&
                        cardRequest.getExpirationDate().toString().isEmpty() &&
                        cardRequest.getExpirationDate().isBefore(LocalDate.now())
                ) ||
                (cardRequest.getCvv() == null && cardRequest.getCvv().isEmpty())
        ) {
            throw new RuntimeException("invalid card details");
        } else {
            card = new Card();
            card.setCardNumber(cardRequest.getCardNumber());
            card.setExpirationDate(cardRequest.getExpirationDate());
            card.setCvv(cardRequest.getCvv());
            card.setBalance(
                    Math.round(
                            ThreadLocalRandom.current().nextDouble(500.0, 3000.0) * 100.0
                    ) / 100.0
            );
            card.setOwner(owner);
            paymentRepository.save(card);
        }

        return mapToCardResponse(card);
    }

    public List<CardResponse> getMyCards(String userEmail) {
        User owner = userRepository.findByEmail(userEmail).orElseThrow(
                () -> new UserNotFoundException("user not found")
        );
        List<Card> cards = paymentRepository.findAllByOwner_Id(owner.getId());
        return cards.stream().map(this::mapToCardResponse).toList();
    }

    private CardResponse mapToCardResponse(Card card) {
        CardResponse cardResponse = new CardResponse();
        cardResponse.setCardId(card.getCardId());
        cardResponse.setCardNumber(card.getCardNumber());
        cardResponse.setExpirationDate(card.getExpirationDate());
        cardResponse.setCvv(card.getCvv());
        cardResponse.setBalance(card.getBalance());
        cardResponse.setExpired(card.isExpired());
        return cardResponse;
    }

    public void deleteCard(Long cardId) {
        paymentRepository.deleteById(cardId);
    }

    public List<CardResponse> getActiveCards(String userEmail) {
        List<CardResponse> allCards = getMyCards(userEmail);
        //return only active cards
        return allCards.stream().filter(card -> !card.isExpired()).toList();
    }
}
