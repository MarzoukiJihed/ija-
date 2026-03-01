package com.example.event_plateforme_backend.order;

import com.example.event_plateforme_backend.ticket.PurchasedTicketRequest;
import lombok.*;

import java.util.List;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class OrderRequest {

    private Long eventId;
    private Long cardId;
    private List<PurchasedTicketRequest> tickets;
}
