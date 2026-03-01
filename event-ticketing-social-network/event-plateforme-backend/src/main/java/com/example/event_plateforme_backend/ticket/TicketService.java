package com.example.event_plateforme_backend.ticket;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.event.EventRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;


@Service

public class TicketService {
    private final TicketRepository ticketRepository;

    public TicketService(TicketRepository ticketRepository) {
        this.ticketRepository = ticketRepository;
    }

    public List<TicketResponse> getTicketsByEventId(Long eventId) {
        List<Ticket> tickets = ticketRepository.findAllByEvent_EventId(eventId);
        return tickets.stream()
                .map(this::mapToTicketResponse).toList();
    }

    public TicketResponse mapToTicketResponse(Ticket ticket) {
        TicketResponse ticketResponse = new TicketResponse();
        ticketResponse.setPrice(ticket.getPrice());
        ticketResponse.setQuantity(ticket.getQuantity());
        ticketResponse.setTicketId(ticket.getTicketId());
        ticketResponse.setSeatType(ticket.getSeatType());
        ticketResponse.setEventId(ticket.getEvent().getEventId());
        return ticketResponse;
    }


    /*public Map<String, Double> getMinMaxPrice() {
        Double minPrice = ticketRepository.findMinPrice();
        Double maxPrice = ticketRepository.findMaxPrice();
        return Map.of("Min", minPrice,
                "Max", maxPrice);
    }*/
     public  Double getMinPrice() {
         return ticketRepository.findMinPrice();
     }

    public Double getMaxPrice() {
        return ticketRepository.findMaxPrice();
    }


}
