package com.example.event_plateforme_backend.ticket;

import com.example.event_plateforme_backend.order.Order;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity
public class PurchasedTicket {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "order_id", nullable = false)
    @JsonIgnore
    private Order order;

    @ManyToOne
    @JoinColumn(name = "ticket_id", nullable = false)
    @JsonIgnore
    private Ticket ticketType; // Refers to the "Ticket" entity

    private Integer quantity; // How many of this type the user bought

    private Double subtotal; // quantity * ticketType.price

    public PurchasedTicket(Long id, Order order, Ticket ticketType, Integer quantity, Double subtotal) {
        this.id = id;
        this.order = order;
        this.ticketType = ticketType;
        this.quantity = quantity;
        this.subtotal = subtotal;
    }

    public PurchasedTicket() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Order getOrder() {
        return order;
    }

    public void setOrder(Order order) {
        this.order = order;
    }

    public Ticket getTicketType() {
        return ticketType;
    }

    public void setTicketType(Ticket ticketType) {
        this.ticketType = ticketType;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(Double subtotal) {
        this.subtotal = subtotal;
    }
}
