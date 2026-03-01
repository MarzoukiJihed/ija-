package com.example.event_plateforme_backend.cli.seeders;

import com.example.event_plateforme_backend.cli.constants.Places;
import com.example.event_plateforme_backend.event.EventService;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import com.example.event_plateforme_backend.utils.ImageUtils;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.javafaker.Faker;
import lombok.RequiredArgsConstructor;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class EventSeeder {

    private final UserRepository userRepository;
    private final EventService eventService;
    private final Faker faker = new Faker();

    private final static String[] template = {"Event", "Conference", "Workshop", "Seminar", "Webinar", "Workshop", "Meetup", "Conference", "Summit", "Conference"};
    private final static String[] categories = {"Technology", "Business", "Art", "Music", "Sports", "Food", "Travel", "Health", "Education", "Science"};
    public void seed(int count) throws IOException {

        List<User> allUsers = userRepository.findAll();
        if (allUsers.isEmpty()) {
            throw new IllegalStateException("No users available to assign as event organizers");
        }

        for (int i = 0; i < count; i++) {


            String title = faker.book().title()
                    + " " + template[
                    faker.number().numberBetween(0, template.length - 1)
                    ];


            String description = faker.lorem().paragraph();


            String category = categories[
                    faker.number().numberBetween(0, categories.length - 1)
                    ];

            String startDate = LocalDateTime.now().plusDays(faker.number().numberBetween(1, 30)).toString();
            String endDate = LocalDateTime.now().plusDays(faker.number().numberBetween(31, 60)).toString();

            List<MultipartFile> images = generateRandomEventImages(category);

            User organizer = allUsers.get(
                    faker.number().numberBetween(0, allUsers.size() - 1)
            );

            // build a location string in the format ex: "sfax, sfax, Al-medina"
            String location = generateRandomLocation();

            String ticketJson = generateRandomTickets();

            eventService.createEvent(
                    title,
                    description,
                    startDate.substring(0, startDate.indexOf("T")),
                    endDate.substring(0, endDate.indexOf("T")),
                    location,
                    category,
                    organizer.getEmail(),
                    images,
                    ticketJson
            );

            // TODO: create event
            System.out.println(title+"-"+ images.get(0).getOriginalFilename());
        }
    }

    private List<MultipartFile> generateRandomEventImages(String category) throws IOException {
        int imageCount = faker.number().numberBetween(1, 6); // 1-5 images per event
        List<MultipartFile> images = new ArrayList<>();

        // Find matching theme for our category
        String theme = category.toLowerCase();

        for (int i = 0; i < imageCount; i++) {
            try {
                String imageUrl = downloadRandomEventImage(theme);
                MockMultipartFile imageFile = ImageUtils.downloadImageAsMockMultipart(imageUrl);
                System.out.println("Downloaded image: " + imageUrl);
                images.add(imageFile);
            } catch (Exception e) {
                System.err.println("Failed to download image: " + e.getMessage());
                // Fallback to a default image if there's an error
            }
        }

        return images;
    }

    private String downloadRandomEventImage(String theme) {
        return "https://picsum.photos/800/600?random=" + UUID.randomUUID();
    }

    private String generateRandomLocation() {
        List<String> governorates = new ArrayList<>(Places.tunisia.keySet());
        String gov = governorates.get(faker.number().numberBetween(0, governorates.size()));

        Map<String, List<String>> delegations = Places.tunisia.get(gov);
        List<String> delegationKeys = new ArrayList<>(delegations.keySet());
        String delegation = delegationKeys.get(faker.number().numberBetween(0, delegationKeys.size()));

        List<String> cities = delegations.get(delegation);
        String city = cities.get(faker.number().numberBetween(0, cities.size()));

        return gov + ", " + delegation + ", " + city + ", Somewhere";
    }

    private String generateRandomTickets() throws JsonProcessingException {
        int numTickets = faker.number().numberBetween(1, 5);

        List<Map<String, Object>> tickets = new ArrayList<>();

        for (int j = 0; j < numTickets; j++) {
            tickets.add(
                    Map.of(
                            "seatType", "Type " + (j + 1),
                            "quantity", faker.number().numberBetween(1000, 5000),
                            "price", faker.number().randomDouble(2, 10, 100)
                    )
            );
        }

        ObjectMapper objectMapper = new ObjectMapper();
        return objectMapper.writeValueAsString(tickets);
    }

}