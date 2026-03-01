package com.example.event_plateforme_backend.payment;

import lombok.*;

import java.time.LocalDate;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Setter
@Getter
public class CardRequest {
    private String cardNumber;
    private LocalDate expirationDate;
    private String cvv;






}
