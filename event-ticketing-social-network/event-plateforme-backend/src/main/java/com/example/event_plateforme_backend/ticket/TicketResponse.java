package com.example.event_plateforme_backend.ticket;

public class TicketResponse {
    private Long ticketId;
    private String seatType;
    private Integer quantity;
    private Double price;
    private Long eventId;

    public TicketResponse(Ticket ticket) {
        this.ticketId = ticket.getTicketId();
        this.seatType = ticket.getSeatType();
        this.quantity = ticket.getQuantity();
        this.price = ticket.getPrice();
        this.eventId = ticket.getEvent().getEventId();
    }


    public TicketResponse() {
    }


    public Long getTicketId() {
        return ticketId;
    }

    public void setTicketId(Long ticketId) {
        this.ticketId = ticketId;
    }

    public String getSeatType() {
        return seatType;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public Long getEventId() {
        return eventId;
    }

    public void setEventId(Long eventId) {
        this.eventId = eventId;
    }
}
