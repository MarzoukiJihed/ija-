package com.example.event_plateforme_backend.statics;

import com.example.event_plateforme_backend.order.Order;
import com.example.event_plateforme_backend.order.OrderRepository;
import com.example.event_plateforme_backend.ticket.PurchasedTicket;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class StatsService {

    private final OrderRepository orderRepository;

    // Returns total revenue grouped by ticket seat type
    public Map<String, Double> getTotalRevenueByTicketTypes(Long eventId) {
        return orderRepository.findAllByEvent_EventId(eventId)
                .stream()
                .flatMap(order -> order.getTickets().stream())
                .collect(Collectors.groupingBy(
                        purchasedTicket -> purchasedTicket.getTicketType().getSeatType(),
                        Collectors.summingDouble(PurchasedTicket::getSubtotal)
                ));
    }

    //get the totals of orders
    public int getTotalOrders(Long eventId) {
        return orderRepository.findAllByEvent_EventId(eventId).size();



    }
    }


