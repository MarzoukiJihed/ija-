package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.user.UserMapper;
import com.example.event_plateforme_backend.user.UserResponse;
import com.example.event_plateforme_backend.utils.ImageUtils;

import java.util.stream.Collectors;

public class EventMapper {


    public static EventResponse toEventResponse(Event event) {
        return EventResponse.builder()
                .id(event.getEventId())
                .title(event.getEventTitle())
                .description(event.getEventDescription())
                .startDate(event.getEventStartDate())
                .endDate(event.getEventEndDate())
                .location(event.getEventLocation())
                .category(event.getEventCategory())
                .organizerId(event.getEventOrganizer().getId())
                .organizerName(event.getEventOrganizer().getFirstName() + " " + event.getEventOrganizer().getLastName())
                .imagePaths(event.getEventImages().stream().map(eventImage -> ImageUtils.constructImageUrls(eventImage.lines().toList(), "events").get(0)).collect(Collectors.toList()))
                .eventParticipants(
                        event.getEventParticipants().stream()
                                .map(user -> new UserMapper().ToUserResponse(user))
                                .collect(Collectors.toList())
                )
                .build();
    }
}
