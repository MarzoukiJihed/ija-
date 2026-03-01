package com.example.event_plateforme_backend.payment;

import java.time.LocalDate;

public class CardResponse {
    private Long cardId;
    private String cardNumber;
    private LocalDate expirationDate;
    private String cvv;
    private double balance;
    private boolean isExpired;


    public CardResponse() {
    }

    public CardResponse(Long cardId, String cardNumber, LocalDate expirationDate, String cvv, String cvv1,
                        boolean isExpired) {
        this.cardId = cardId;
        this.cardNumber = cardNumber;
        this.expirationDate = expirationDate;
        this.cvv = cvv1;
        this.isExpired = isExpired;
    }

    public Long getCardId() {
        return cardId;
    }

    public void setCardId(Long cardId) {
        this.cardId = cardId;
    }

    public String getCardNumber() {
        return cardNumber;
    }

    public void setCardNumber(String cardNumber) {
        this.cardNumber = cardNumber;
    }

    public LocalDate getExpirationDate() {
        return expirationDate;
    }

    public void setExpirationDate(LocalDate expirationDate) {
        this.expirationDate = expirationDate;
    }

    public String getCvv() {
        return cvv;
    }

    public void setCvv(String cvv) {
        this.cvv = cvv;
    }

    public boolean isExpired() {
        return isExpired;
    }

    public void setExpired(boolean expired) {
        isExpired = expired;
    }

    public double getBalance() {
        return balance;
    }

    public void setBalance(double balance) {
        this.balance = balance;
    }
}
