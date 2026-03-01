package com.example.event_plateforme_backend.payment;


import com.example.event_plateforme_backend.user.User;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.util.Random;
import java.util.concurrent.ThreadLocalRandom;

@Entity
@Table (name = "cards")
@Builder
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class Card {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long cardId;
    private String cardNumber;
    @Column(columnDefinition = "DATE")
    private LocalDate expirationDate;
    private String cvv;
    private boolean isExpired;
    private double balance;
    @ManyToOne
    @JoinColumn(name = "owner_id", nullable = false)
    @JsonIgnore
    private User owner;


    public boolean isExpired() {
        return this.expirationDate.isBefore(LocalDate.now());
    }
}