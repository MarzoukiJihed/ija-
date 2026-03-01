package com.example.event_plateforme_backend.order;

import com.example.event_plateforme_backend.ticket.PurchasedTicketResponse;
import com.example.event_plateforme_backend.ticket.Ticket;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

public class OrderResponse {
    private Long orderId;
    private Long eventId;
    private Long cardId;
    private List<PurchasedTicketResponse> tickets;


    public OrderResponse(Order order) {
        this.orderId = order.getOrderId();
        this.eventId = order.getEvent().getEventId();
        this.cardId = order.getCard().getCardId();
        this.tickets = order.getTickets() == null ? Collections.emptyList() :
                order.getTickets().stream()
                        .map(purchasedTicket -> {
                            Ticket ticketType = purchasedTicket.getTicketType();
                            return new PurchasedTicketResponse(
                                    purchasedTicket.getId(),
                                    ticketType != null ? ticketType.getSeatType() : null,
                                    purchasedTicket.getQuantity(),
                                    purchasedTicket.getSubtotal()
                            );
                        })
                        .collect(Collectors.toList());
    }

    public Long getOrderId() {
        return orderId;
    }

    public void setOrderId(Long orderId) {
        this.orderId = orderId;
    }

    public Long getEventId() {
        return eventId;
    }

    public void setEventId(Long eventId) {
        this.eventId = eventId;
    }

    public Long getCardId() {
        return cardId;
    }

    public void setCardId(Long cardId) {
        this.cardId = cardId;
    }

    public List<PurchasedTicketResponse> getTickets() {
        return tickets;
    }

    public void setTickets(List<PurchasedTicketResponse> tickets) {
        this.tickets = tickets;
    }
}
