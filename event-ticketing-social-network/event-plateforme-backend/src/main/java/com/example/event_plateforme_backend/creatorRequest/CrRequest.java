package com.example.event_plateforme_backend.creatorRequest;

import jakarta.persistence.Entity;
import lombok.*;
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CrRequest {
    private String reason;
}
