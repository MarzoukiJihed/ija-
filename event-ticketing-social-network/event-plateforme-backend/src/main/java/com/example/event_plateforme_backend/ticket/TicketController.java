package com.example.event_plateforme_backend.ticket;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("tickets")
public class TicketController {

    private final TicketService ticketService;

    public TicketController(TicketService ticketService) {
        this.ticketService = ticketService;
    }

    @GetMapping("/{eventId}")
    public ResponseEntity<List<TicketResponse>> getTicketsByEventId(@PathVariable Long eventId) {
        List<TicketResponse> tickets = ticketService.getTicketsByEventId(eventId);
        return ResponseEntity.ok(tickets);
    }
    //get the min and max price of tickets

    /*@GetMapping("/min-max-price")
    public ResponseEntity<Map<String, Double>> getMinMaxPrice() {
        Map<String, Double> minMaxPrice = ticketService.getMinMaxPrice();
        return ResponseEntity.ok(minMaxPrice);
    }*/
    @GetMapping("/min-price")
    public ResponseEntity<Double> getMinPrice() {
        Double minPrice = ticketService.getMinPrice();
        return ResponseEntity.ok(minPrice);
    }

    @GetMapping("/max-price")
    public ResponseEntity<Double> getMaxPrice() {
        Double maxPrice = ticketService.getMaxPrice();
        return ResponseEntity.ok(maxPrice);
    }
}
