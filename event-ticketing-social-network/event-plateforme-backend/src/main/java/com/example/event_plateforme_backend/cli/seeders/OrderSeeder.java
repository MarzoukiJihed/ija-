package com.example.event_plateforme_backend.cli.seeders;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.event.EventRepository;
import com.example.event_plateforme_backend.order.OrderRequest;
import com.example.event_plateforme_backend.order.OrderService;
import com.example.event_plateforme_backend.payment.Card;
import com.example.event_plateforme_backend.payment.PaymentRepository;
import com.example.event_plateforme_backend.ticket.PurchasedTicketRequest;
import com.example.event_plateforme_backend.ticket.Ticket;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import com.github.javafaker.Faker;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
@RequiredArgsConstructor
public class OrderSeeder {
    private final OrderService orderService;
    private final UserRepository userRepository;
    private final EventRepository eventRepository;
    private final PaymentRepository paymentRepository;

    private final Faker faker = new Faker();

    @Transactional
    public void seed(int count) {
        List<User> allUsers = userRepository.findAll();
        List<Event> allEvents = eventRepository.findAll();
        for (int i = 0; i < count; i++) {
            User chosenUser = allUsers.get(
                    faker.number().numberBetween(0, allUsers.size())
            );
            Event chosenEvent = allEvents.get(
                    faker.number().numberBetween(0, allEvents.size())
            );

            List<Card> cardsByUser = paymentRepository.findAllByOwner_Id(chosenUser.getId());
            if (cardsByUser.isEmpty()) continue;

            List<Ticket> availableTickets = new ArrayList<>(chosenEvent.getTickets());
            if (availableTickets.isEmpty()) continue;

            Collections.shuffle(availableTickets);

            int ticketTypeCount = faker.number().numberBetween(1, availableTickets.size() + 1);
            List<PurchasedTicketRequest> ticketsReq = new ArrayList<>();
            double totalCost = 0;

            for (int j = 0; j < ticketTypeCount; j++) {
                Ticket chosenTicket = availableTickets.get(j);
                if (chosenTicket.getQuantity() <= 0) continue;

                int maxQty = Math.min(chosenTicket.getQuantity(), 5); // Limit quantity per order
                int quantity = faker.number().numberBetween(1, maxQty + 1);

                double subtotal = chosenTicket.getPrice() * quantity;
                totalCost += subtotal;

                ticketsReq.add(PurchasedTicketRequest.builder()
                        .ticketTypeId(chosenTicket.getTicketId())
                        .quantity(quantity)
                        .subtotal(subtotal)
                        .build());
            }

            // Skip if nothing added
            if (ticketsReq.isEmpty()) continue;

            // Pick a card that has enough balance
            double finalTotalCost = totalCost;
            Card chosenCard = cardsByUser.stream()
                    .filter(card -> card.getBalance() >= finalTotalCost)
                    .findFirst()
                    .orElse(null);

            if (chosenCard == null) continue; // skip this round if no card has enough money

            // Debug logs
            System.out.println("User: " + chosenUser.getEmail());
            System.out.println("Event: " + chosenEvent.getEventTitle());
            System.out.println("Total cost: " + totalCost);
            System.out.println("Card: " + chosenCard.getCardId() + " | Balance: " + chosenCard.getBalance());
            System.out.println("Tickets: " + ticketsReq.stream().map(
                    req -> req.getTicketTypeId() + " x" + req.getQuantity() + " ($" + req.getSubtotal() + ")"
            ).toList());

            // Proceed with order
            OrderRequest orderRequest = OrderRequest.builder()
                    .eventId(chosenEvent.getEventId())
                    .cardId(chosenCard.getCardId())
                    .tickets(ticketsReq)
                    .build();

            orderService.createOrder(orderRequest, chosenUser.getEmail());
        }

    }
}
