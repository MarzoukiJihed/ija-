package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserResponse;
import lombok.*;

import java.util.List;

@Builder
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class EventResponse {
    private Long id;
    private String title;
    private String description;
    private String startDate;
    private String endDate;
    private String location;
    private String category;
    private Long organizerId;
    private String organizerName;
    private List<String> imagePaths;  // ✅ List of image paths
    private List<UserResponse> eventParticipants;


}
