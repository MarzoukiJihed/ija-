package com.example.event_plateforme_backend.ticket;

import lombok.*;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class PurchasedTicketRequest {
    private Long ticketTypeId;
    private Integer quantity;
    private Double subtotal;

}

