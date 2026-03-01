package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.ticket.TicketRepository;
import com.example.event_plateforme_backend.ticket.TicketRequest;
import com.example.event_plateforme_backend.ticket.TicketResponse;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserMapper;
import com.example.event_plateforme_backend.user.UserResponse;
import com.example.event_plateforme_backend.utils.ImageUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@CrossOrigin(origins = "*")
@RestController
@RequestMapping("events")
@RequiredArgsConstructor
public class EventController {

    private final EventService eventService;
    private final EventRepository eventRepository;


    @PostMapping(value = "/create")

    public ResponseEntity<String> createEvent(
            /*@RequestPart("event") EventRequest eventRequest,*/
            @RequestPart("title") String title,
            @RequestPart("description") String description,
            @RequestPart("startDate") String startDate,
            @RequestPart("endDate") String endDate,
            @RequestPart("location") String location,
            @RequestPart("category") String category,
            @AuthenticationPrincipal User organizer,
            @RequestPart(value = "image", required = false)
            List<MultipartFile> imageFiles,
            @RequestPart(value = "tickets", required = false)
            String ticketsJson
    ) {
        Event event = null;

        CustomResponse response;
        try {
            String userEmail = organizer.getUsername();
            event = eventService.createEvent(
                    title,
                    description,
                    startDate,
                    endDate,
                    location,
                    category,
                    userEmail,
                    imageFiles,
                    ticketsJson
            );
        } catch (IOException e) {
            System.out.println(e.getMessage());
            System.out.println(e.getCause());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
        return ResponseEntity.status(HttpStatus.CREATED).body("Event created successfully");
    }

    @GetMapping("/{id}")
    public ResponseEntity<EventResponse> getEventById(@PathVariable Long id) {
        Event event = eventService.getEventById(id);
        if (event == null) {
            return ResponseEntity.notFound().build();
        }


        return ResponseEntity.ok(EventMapper.toEventResponse(event));  // ✅ Convert Event -> EventResponse DTO
    }

    @GetMapping("/all")
    public ResponseEntity<List<EventResponse>> getAllEvents() {
        List<Event> events = eventService.getAllEvents();
        /*for (Event event : ) {
            EventResponse eventResponse = new EventResponse(event);
            eventResponse.setImagePaths(ImageUtils.constructImageUrls(event.getEventImages(), "events"));
            events.add(eventResponse);
        }*/
        return ResponseEntity.ok(events.stream().map(EventMapper::toEventResponse).collect(Collectors.toList()));
    }

    @GetMapping("/getMyEvents")
    public ResponseEntity<List<EventResponse>> getMyEvents(@AuthenticationPrincipal User user) {
        List<Event> events = eventService.getMyEvents(user);
        /*for (Event event : ) {
            EventResponse eventResponse = new EventResponse(event);
            eventResponse.setImagePaths(ImageUtils.constructImageUrls(event.getEventImages(), "events"));
            eventResponse.setEventParticipants(
                    event.getEventParticipants().stream()
                            .map(u -> new UserMapper().ToUserResponse(u))
                            .collect(Collectors.toList())
            );
            events.add(eventResponse);
        }*/
        return ResponseEntity.ok(events.stream()
                .map(EventMapper::toEventResponse).toList()
        );
    }

    @GetMapping("/images/{imageName}")
    public ResponseEntity<Resource> getEventImage(@PathVariable String imageName) throws IOException {
        Map<String, Object> imageData = ImageUtils.getImage(imageName, "events/");

        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(imageData.get("contentType").toString()))
                .body((Resource) imageData.get("name"));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> deleteEvent(@PathVariable Long id) {
        eventService.deleteEvent(id);
        return ResponseEntity.ok("Event deleted successfully");
    }

    @PatchMapping("/update/{id}")
    public ResponseEntity<String> updateEvent(
            @PathVariable Long id,
            @RequestBody EventRequest eventRequest
    ) {
        eventService.updateEvent(id, eventRequest);
        return ResponseEntity.ok("Event updated successfully");
    }

    @GetMapping("/search")
    public ResponseEntity<List<EventResponse>> searchEvents(
            @RequestParam(required = false) String location,
            @RequestParam(required = false) String title,
            @RequestParam(required = false) String categories
    ) {

        List<String> categoryList = (categories != null && !categories.isBlank())
                ? Arrays.asList(categories.split(","))
                : null;

        List<Event> events = eventService.searchEvents(location, title, categoryList);

        return ResponseEntity.ok(
                events.stream()
                        .map(EventMapper::toEventResponse)
                        .collect(Collectors.toList())
        );
    }

    @GetMapping("/getCategories")
    public ResponseEntity<List<String>> getCategories() {
        List<String> categories = eventService.getCategories();
        return ResponseEntity.ok(categories);
    }




}

