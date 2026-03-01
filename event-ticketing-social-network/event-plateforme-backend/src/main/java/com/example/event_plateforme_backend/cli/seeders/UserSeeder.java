package com.example.event_plateforme_backend.cli.seeders;

import com.example.event_plateforme_backend.role.RoleRepository;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import com.example.event_plateforme_backend.user.UserService;
import com.example.event_plateforme_backend.utils.ImageUtils;
import com.github.javafaker.Faker;
import lombok.RequiredArgsConstructor;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

@Service
@RequiredArgsConstructor
public class UserSeeder {

    private final UserRepository userRepository;
    private final UserService userService;
    private final PasswordEncoder passwordEncoder;
    private final RoleRepository roleRepository;
    private final Faker faker = new Faker();
    public void seed(int count) throws IOException {
        for (int i = 0; i < count; i++) {
            String imageUrl = downloadRandomUserImage(); // Get the profile pic from the internet
            MockMultipartFile imageFile = ImageUtils.downloadImageAsMockMultipart(imageUrl);

            String rawPassword = "password123"; // or faker it
            User user = User.builder()
                    .firstName(faker.name().firstName())
                    .lastName(faker.name().lastName())
                    .email(faker.internet().emailAddress())
                    .phoneNumber(faker.phoneNumber().extension())
                    .gender(faker.dog().gender())
                    .accountLocked(false)
                    .roles(
                            List.of(
                                    roleRepository.findAll().get(
                                            faker.number().numberBetween(0, roleRepository.findAll().size())
                                    )

                            )
                    )
                    .enabled(true)
                    .password(passwordEncoder.encode(rawPassword))
                    .build();
            Long id = userRepository.save(user).getId();

            userService.updateProfilePicture(id, imageFile);

            System.out.println("Seeded user: " + user.getEmail() + " | Password: " + rawPassword);
        }
    }

    private String downloadRandomUserImage() {
        return "https://randomuser.me/api/portraits/" +
                (faker.bool().bool() ? "men" : "women") + "/" +
                faker.number().numberBetween(1, 99) + ".jpg";
    }
}

