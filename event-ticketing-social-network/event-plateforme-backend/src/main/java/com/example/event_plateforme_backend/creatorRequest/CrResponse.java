package com.example.event_plateforme_backend.creatorRequest;

import com.example.event_plateforme_backend.user.UserResponse;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CrResponse {
    private String id;
    private String reason;
    private UserResponse user;
    private String status;
    private LocalDateTime createdAt;
}
