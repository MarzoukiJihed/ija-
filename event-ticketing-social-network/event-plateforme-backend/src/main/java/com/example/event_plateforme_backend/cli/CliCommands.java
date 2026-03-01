package com.example.event_plateforme_backend.cli;

import com.example.event_plateforme_backend.cli.seeders.CreditCardSeeder;
import com.example.event_plateforme_backend.cli.seeders.EventSeeder;
import com.example.event_plateforme_backend.cli.seeders.OrderSeeder;
import com.example.event_plateforme_backend.cli.seeders.UserSeeder;
import com.example.event_plateforme_backend.role.Role;
import com.example.event_plateforme_backend.role.RoleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.shell.standard.ShellComponent;
import org.springframework.shell.standard.ShellMethod;
import org.springframework.shell.standard.ShellOption;

import java.io.IOException;
import java.util.List;

@ShellComponent
@RequiredArgsConstructor
public class CliCommands {

    private final UserSeeder userSeeder;
    private final CreditCardSeeder creditCardSeeder;
    private final EventSeeder eventSeeder;
    private final OrderSeeder orderSeeder;
    private final RoleRepository roleRepository;

    @ShellMethod("Seed users with fake data")
    public String seedUsers(@ShellOption(defaultValue = "10") int count) throws IOException {
        userSeeder.seed(count);
        return count + " users seeded successfully!";
    }

    @ShellMethod(key = "give-them-cards", value = "Seed credit cards with fake data and randomly assign them to users")
    public String assignCreditCardsToUsers(@ShellOption(defaultValue = "10") int count) {
        creditCardSeeder.seed(count);
        return "Credit cards seeded successfully!";
    }

    @ShellMethod("seed fake events named with funny names")
    public String seedEvents(@ShellOption(defaultValue = "10") int count) throws IOException {
        eventSeeder.seed(count);
        return "Events seeded successfully!";
    }

    @ShellMethod("seed fake orders")
    public String seedOrders(@ShellOption(defaultValue = "10") int count) {
        orderSeeder.seed(count);
        return "Orders seeded successfully!";
    }

    @ShellMethod("insert roles")
    public String insertRoles() {
        List<String> roles = List.of("ADMIN", "USER", "CREATOR");
        roles.forEach(role -> {
            roleRepository.save(
                    Role.builder()
                            .name(role)
                            .build()
            );
        });
        return "Roles inserted successfully!";
    }

}
