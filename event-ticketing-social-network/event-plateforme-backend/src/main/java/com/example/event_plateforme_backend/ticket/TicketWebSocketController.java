package com.example.event_plateforme_backend.ticket;

import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@Controller
public class TicketWebSocketController {


    private final SimpMessagingTemplate messagingTemplate;

    public TicketWebSocketController(SimpMessagingTemplate messagingTemplate) {
        this.messagingTemplate = messagingTemplate;
    }

    public void broadcastTicketUpdate(Long eventId, int newAvailableSeats) {
        Map<String, Object> payload = new HashMap<>();
        payload.put("eventId", eventId);
        payload.put("availableSeats", newAvailableSeats);

        messagingTemplate.convertAndSend("/topic/tickets/" + eventId, payload);
    }
}

/*
* chnia ?
*
* mahoush restcontroller edheka
* */
