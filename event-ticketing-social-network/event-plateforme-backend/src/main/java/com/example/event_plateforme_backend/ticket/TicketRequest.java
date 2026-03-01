package com.example.event_plateforme_backend.ticket;

public class TicketRequest {
    private String seatType;
    private Integer quantity;
    private Double price;
    private Long eventId;

    public TicketRequest(String seatType, Integer quantity, Double price, Long eventId) {
        this.seatType = seatType;
        this.quantity = quantity;
        this.price = price;
        this.eventId = eventId;
    }

    public TicketRequest() {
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
