package com.example.event_plateforme_backend.statics;

import com.example.event_plateforme_backend.order.Order;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("stats")
@RequiredArgsConstructor
public class StatsController {
    private final StatsService statsService;


    @GetMapping("/revenue/{eventId}")
    public ResponseEntity<?> getMonthlyRevenue(@PathVariable Long eventId) {

        return ResponseEntity.ok(statsService.getTotalRevenueByTicketTypes(eventId));
    }

    @GetMapping("/orders/{eventId}")
    public ResponseEntity<Integer> getTotalOrders(@PathVariable Long eventId) {
        return ResponseEntity.ok(statsService.getTotalOrders(eventId));
    }
}
