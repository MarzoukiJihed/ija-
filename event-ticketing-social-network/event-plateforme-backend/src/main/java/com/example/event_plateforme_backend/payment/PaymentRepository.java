package com.example.event_plateforme_backend.payment;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface PaymentRepository extends JpaRepository<Card, Long> {
    Optional<Card> findCardByCardNumber(String cardNumber);

    List<Card> findAllByOwner_Id(Long userId);

    void deleteByCardId(Long cardId);

    // hani baddelt hattit find all jemla w mahabesh yjibli chay// mm ey
}
