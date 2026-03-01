package com.example.event_plateforme_backend.cli.seeders;

import com.example.event_plateforme_backend.payment.Card;
import com.example.event_plateforme_backend.payment.CardRequest;
import com.example.event_plateforme_backend.payment.PaymentRepository;
import com.example.event_plateforme_backend.payment.PaymentService;
import com.example.event_plateforme_backend.user.UserRepository;
import com.github.javafaker.CreditCardType;
import com.github.javafaker.Faker;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class CreditCardSeeder {

    private final PaymentRepository paymentRepository;
    private final UserRepository userRepository;
    private final PaymentService paymentService;
    private final Faker faker = new Faker();

        public void seed(int count) {
            var users = userRepository.findAll();
            for (int i = 0; i < count; i++) {
                CardRequest cardrequest = CardRequest.builder()
                        .cardNumber(faker.finance().creditCard(CreditCardType.MASTERCARD).replace("-", ""))
                        .cvv(faker.number().digits(3))
                        .expirationDate(LocalDate.now().plusDays(faker.number().numberBetween(1, 1825)))
                        .build();
                paymentService.saveCard(cardrequest,users.get(faker.number().numberBetween(0, users.size() - 1)).getEmail());
                System.out.println("Seeded card: " + cardrequest.getCardNumber());
            }
        }}
