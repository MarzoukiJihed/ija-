package com.example.event_plateforme_backend;

import com.example.event_plateforme_backend.role.Role;
import com.example.event_plateforme_backend.role.RoleRepository;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;

@SpringBootApplication
@EnableJpaAuditing
@EnableAsync
public class EventPlateformeBackendApplication {

	public static void main(String[] args) {
		SpringApplication.run(EventPlateformeBackendApplication.class, args);
	}

	@Bean
	public CommandLineRunner runner(RoleRepository roleRepository,
									UserRepository userRepository,
									PasswordEncoder passwordEncoder) {
		return args -> {
			if (roleRepository.findByName("USER").isEmpty()) {
                roleRepository.save(
						Role.builder()
								.name("USER")
								.build()
				);
            }

			if (roleRepository.findByName("ADMIN").isEmpty()) {
                roleRepository.save(
                        Role.builder()
                                .name("ADMIN")
                                .build()
                );
            }

			if (roleRepository.findByName("CREATOR").isEmpty()) {
                roleRepository.save(
                        Role.builder()
                                .name("CREATOR")
                                .build()
                );
            }

			// initialize an admin user
			if (userRepository.findByEmail("ija.admin@gmail.com").isEmpty()) {
                userRepository.save(
                        User.builder()
                                .firstName("Ija+")
                                .lastName("Admin")
								.roles(List.of(roleRepository.findByName("ADMIN").get()))
                                .email("ija.admin@gmail.com")
								.enabled(true)
								.accountLocked(false)
                                .password(passwordEncoder.encode("admin123"))
                                .build()
                );
            }
		};
	}
}
