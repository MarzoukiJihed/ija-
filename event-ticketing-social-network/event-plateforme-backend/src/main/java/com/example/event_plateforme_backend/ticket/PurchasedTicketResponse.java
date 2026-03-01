package com.example.event_plateforme_backend.ticket;

public class PurchasedTicketResponse {
    private Long id;
    private String ticketTypeSeatType;
    private Integer quantity;
    private Double subtotal;

    public PurchasedTicketResponse(Long id, String ticketTypeSeatType, Integer quantity, Double subtotal) {
        this.id = id;
        this.ticketTypeSeatType = ticketTypeSeatType;
        this.quantity = quantity;
        this.subtotal = subtotal;
    }

    public PurchasedTicketResponse() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTicketTypeSeatType() {
        return ticketTypeSeatType;
    }

    public void setTicketTypeSeatType(String ticketTypeSeatType) {
        this.ticketTypeSeatType = ticketTypeSeatType;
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


