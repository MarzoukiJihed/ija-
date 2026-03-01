package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.exception.EventNotFoundException;
import com.example.event_plateforme_backend.exception.UserNotFoundException;
import com.example.event_plateforme_backend.order.Order;
import com.example.event_plateforme_backend.order.OrderRepository;
import com.example.event_plateforme_backend.ticket.Ticket;
import com.example.event_plateforme_backend.ticket.TicketRepository;
import com.example.event_plateforme_backend.ticket.TicketRequest;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import com.example.event_plateforme_backend.user.UserResponse;
import com.example.event_plateforme_backend.utils.ImageUtils;
import com.example.event_plateforme_backend.utils.TextUtils;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.stream.Collectors;


@Service
@RequiredArgsConstructor
public class EventService {
    private final EventRepository repository;
    private final UserRepository userRepository;
    private final OrderRepository orderRepository;
    private final TicketRepository ticketRepository;

    private String uploadDir = System.getProperty("user.dir") + File.separator + "uploads" + File.separator + "events";



    @Transactional
    public Event createEvent(
            String title,
            String description,
            String startDate,
            String endDate,
            String location,
            String category,
            String userEmail,
            List<MultipartFile> imageFiles,
            String ticketsJson
    ) throws IOException {
        User organizer = userRepository.findByEmail(userEmail).orElseThrow(
                () -> new UserNotFoundException("user not found")
        );


        ObjectMapper objectMapper = new ObjectMapper();
        List<Ticket> tickets = objectMapper.readValue(ticketsJson, new TypeReference<List<Ticket>>() {});

        Event event = new Event();
        File directory = new File(uploadDir);
        if (!directory.exists()) {
            directory.mkdirs();
        }

        List<String> imagePaths = new ArrayList<>();
        for (MultipartFile imageFile : imageFiles) {
            String imagePath = uploadDir + File.separator + ImageUtils.renameImageFile(imageFile.getOriginalFilename());
            File file = new File(imagePath);
            imageFile.transferTo(file);
            imagePaths.add(imagePath.substring(uploadDir.length() + 1));
        }

        event.setEventTitle(title);
        event.setEventDescription(description);
        event.setEventStartDate(startDate);
        event.setEventEndDate(endDate);
        event.setEventLocation(location);
        event.setEventCategory(category);
        event.setEventImages(imagePaths);
        event.setEventOrganizer(organizer);

        for (Ticket ticket : tickets) { // Set the organizer for each ticket
            ticket.setEvent(event);
        }

        event.setTickets(tickets);

        userRepository.save(organizer);

        return repository.save(event);
    }


    public Event getEventById(Long id) {
        return repository.findById(id).orElseThrow(()-> new RuntimeException("event not found"));
    }


    public List<Event> getAllEvents() {
        return repository.findAll();
    }

    public List<Event> getMyEvents(User user) {
        return repository.findEventsByEventOrganizerId(user.getId());
    }

    @Transactional
    public List<UserResponse> getParticipants(Long eventId) {
        List<User> participants = orderRepository.findAllByEvent_EventId(eventId).stream()
                // get the user from the order
                .map(Order::getUser)
                .distinct()
                .toList();
        Event event = repository.findById(eventId)
                .orElseThrow(() -> new EventNotFoundException("Event not found"));

        // Update event participants
        event.setEventParticipants(new HashSet<>(participants));
        repository.save(event); // Persist the change

        return participants.stream()
                .map(user -> UserResponse.builder()
                        .id(user.getId())
                        .firstName(user.getFirstName())
                        .lastName(user.getLastName())
                        .email(user.getEmail())
                        .phoneNumber(user.getPhoneNumber())
                        .profilePicture(
                                user.getProfilePicture() != null
                                        ? ImageUtils.constructImageUrls(user.getProfilePicture().lines().toList(), "users").get(0)
                                        : null
                        )
                        .build())
                .collect(Collectors.toList());
    }

    public void deleteEvent(Long id) {
        Event event = repository.findById(id).orElseThrow(() -> new RuntimeException("event not found"));
        for (String imageName : event.getEventImages()) {
            ImageUtils.deleteImage(imageName, "events");
        }
/*
        for (Ticket ticket : event.getTickets()) {
            ticketRepository.deleteById(ticket.getTicketId());
        }*/

        repository.deleteById(id);
    }

    @Transactional
    public void updateEvent(Long id, EventRequest eventRequest) {
        Event event = repository.findById(id).orElseThrow(() -> new RuntimeException("event not found"));
        event.setEventTitle(eventRequest.getTitle());
        event.setEventStartDate(eventRequest.getStartDate());
        event.setEventEndDate(eventRequest.getEndDate());
        repository.save(event);
    }

    public List<Event> searchEvents(String location, String title, List<String> categories) {


        String normalizedLocation = TextUtils.normalize(location);
        String normalizedTitle = TextUtils.normalize(title);
        List<String> normalizedCategories = null;
        if (categories != null) {
            normalizedCategories = categories.stream()
                    .map(TextUtils::normalize)
                    .map(String::toLowerCase)
                    .toList();
        }

        System.err.println("Searching: " + location + ", " + title + ", " + categories);


        return new ArrayList<>(repository.findAll(EventSpecification.search(
                normalizedLocation,
                normalizedTitle,
                normalizedCategories
        )));
    }

    public List<String> getCategories() {
        return repository.findDistinctEventCategories();
    }
}
