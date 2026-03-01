package com.example.event_plateforme_backend.user;

import com.example.event_plateforme_backend.role.Role;
import lombok.*;

import java.time.LocalDateTime;
import java.util.List;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class UserResponse {
    private Long id;
    private String firstName;
    private String lastName;
    private String email;
    private String phoneNumber;
    private String address;
    private String gender;
    private List<String> roles;
    private String profilePicture;
    private LocalDateTime lastSeen;
    private boolean isOnline;

}
