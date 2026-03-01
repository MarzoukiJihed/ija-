package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.ticket.Ticket;
import com.example.event_plateforme_backend.ticket.TicketResponse;

import java.util.List;

public class CustomResponse {

    private List<TicketResponse> tickets;
    private Long eventId;

    public CustomResponse(List<TicketResponse> tickets, Long eventId) {
        this.tickets = tickets;
        this.eventId = eventId;
    }

    public CustomResponse() {
    }

    public List<TicketResponse> getTickets() {
        return tickets;
    }

    public void setTickets(List<TicketResponse> tickets) {
        this.tickets = tickets;
    }

    public Long getEventId() {
        return eventId;
    }

    public void setEventId(Long eventId) {
        this.eventId = eventId;
    }
}