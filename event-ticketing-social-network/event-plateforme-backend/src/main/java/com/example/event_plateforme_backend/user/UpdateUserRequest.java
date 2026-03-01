package com.example.event_plateforme_backend.user;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class UpdateUserRequest {
    private String firstName;
    private String lastName;
    private String gender;
    private String phoneNumber;
    private String address;
}
