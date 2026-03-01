package com.example.event_plateforme_backend.ticket;

import com.example.event_plateforme_backend.event.Event;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity
@Table(name = "tickets")
public class Ticket {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long ticketId;
    private String seatType;
    private Integer quantity;
    private Double price;

    @ManyToOne
    @JoinColumn(name = "event_id", nullable = true)
    @JsonIgnore
    private Event event;

    public Ticket() {
    }

    public Ticket(String seatType, Integer quantity, Double price, Event event) {
        this.seatType = seatType;
        this.quantity = quantity;
        this.price = price;
        this.event = event;
    }

    public Long getTicketId() {
        return ticketId;
    }

    public String getSeatType() {
        return seatType;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public Double getPrice() {
        return price;
    }

    public Event getEvent() {
        return event;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public void setEvent(Event event) {
        this.event = event;
    }
}

