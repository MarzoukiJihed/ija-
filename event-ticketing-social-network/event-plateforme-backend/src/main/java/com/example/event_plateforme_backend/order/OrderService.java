package com.example.event_plateforme_backend.order;

import com.example.event_plateforme_backend.chat.Chat;
import com.example.event_plateforme_backend.chat.ChatRepository;
import com.example.event_plateforme_backend.chat.ChatService;
import com.example.event_plateforme_backend.chat.ChatType;
import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.event.EventRepository;
import com.example.event_plateforme_backend.exception.EventNotFoundException;
import com.example.event_plateforme_backend.exception.UserNotFoundException;
import com.example.event_plateforme_backend.notification.NotificationMessage;
import com.example.event_plateforme_backend.notification.NotificationService;
import com.example.event_plateforme_backend.payment.Card;
import com.example.event_plateforme_backend.payment.PaymentRepository;
import com.example.event_plateforme_backend.ticket.PurchasedTicket;
import com.example.event_plateforme_backend.ticket.Ticket;
import com.example.event_plateforme_backend.ticket.TicketRepository;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserMapper;
import com.example.event_plateforme_backend.user.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;

import static com.example.event_plateforme_backend.chat.ChatType.GROUP;
import static com.example.event_plateforme_backend.notification.NotificationType.NEW_ORDER;

@Service
@RequiredArgsConstructor
public class OrderService {

    private final UserRepository userRepository;
    private final OrderRepository orderRepository;
    private final EventRepository eventRepository;
    private final PaymentRepository paymentRepository;
    private final TicketRepository ticketRepository;
    private final NotificationService notificationService;
    private final ChatService chatService;
    public Long createOrder(OrderRequest orderRequest, String userEmail) {
        User owner = userRepository.findByEmail(userEmail).orElseThrow(
                () -> new UserNotFoundException("user not found")
        );
        Event event = eventRepository.findById(orderRequest.getEventId())
                .orElseThrow(() -> new EventNotFoundException("event not found"));
        Card card = paymentRepository.findById(orderRequest.getCardId()).orElseThrow(
                () -> new RuntimeException("card not found")
        );

        Order order = new Order();
        order.setEvent(event);
        order.setUser(owner);
        order.setCard(card);
        List<PurchasedTicket> purchasedTickets = orderRequest.getTickets()
                .stream()
                .map(req -> {
                    PurchasedTicket pt = new PurchasedTicket();
                    pt.setOrder(order);
                    Ticket ticket = ticketRepository.findById(req.getTicketTypeId()).orElse(null);
                    if (ticketRepository.findAllByEvent_EventId(orderRequest.getEventId()).contains(ticket)) {
                        pt.setTicketType(ticket);
                        pt.setQuantity(req.getQuantity());
                        pt.setSubtotal(req.getSubtotal());
                        if (ticket != null) ticket.setQuantity(ticket.getQuantity() - req.getQuantity());
                        card.setBalance(card.getBalance() - req.getSubtotal());
                    } else throw new RuntimeException();
                    return pt;
                }).toList();
        order.setTickets(purchasedTickets);
        orderRepository.save(order);

        event.getEventParticipants().add(owner);
        eventRepository.save(event);

        // add user to a chat room
        //chatService.getOrCreateGroupChat(event, owner);

        /*notificationService.sendNotification(
                event.getEventOrganizer().getId(),
                NotificationMessage.builder()
                        .type(NEW_ORDER)
                        .topic("New Participation")
                        .content("*"+owner.getFullName()+"* has just joined your event *"+event.getEventTitle()+"*.")
                        .build()
        );*/

        return order.getOrderId();
    }

    public List<Order> getAllOrders(Long userId) {
        return orderRepository.findAllByUserIdOrderByCreatedAtDesc(userId);
    }
}
