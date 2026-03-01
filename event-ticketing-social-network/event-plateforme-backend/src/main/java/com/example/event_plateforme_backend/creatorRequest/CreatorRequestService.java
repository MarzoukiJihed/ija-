package com.example.event_plateforme_backend.creatorRequest;

import com.example.event_plateforme_backend.notification.NotificationMessage;
import com.example.event_plateforme_backend.notification.NotificationService;
import com.example.event_plateforme_backend.role.Role;
import com.example.event_plateforme_backend.role.RoleRepository;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

import static com.example.event_plateforme_backend.creatorRequest.CreatorRequestStatus.*;

@Service
@RequiredArgsConstructor
public class CreatorRequestService {

    private final CreatorRequestRepository creatorRequestRepository;
    private final RoleRepository roleRepository;
    private final UserRepository userRepository;
    private final NotificationService notificationService;
    private final CreatorRequestMapper creatorRequestMapper;

    public String send(User user, CrRequest request) {

        boolean isAdmin = user.getRoles().stream()
                .anyMatch(role -> role.getName().equalsIgnoreCase("ADMIN"));

        boolean isCreator = user.getRoles().stream()
                .anyMatch(role -> role.getName().equalsIgnoreCase("CREATOR"));

        if (isAdmin) {
            throw new IllegalArgumentException("Admin can't be a creator");
        } else if (isCreator) {
            throw new IllegalArgumentException("User is already a creator");
        }

        CreatorRequests creatorRequest = CreatorRequests.builder()
                .user(user)
                .status(PENDING)
                .reason(request.getReason())
                .build();
        return creatorRequestRepository.save(creatorRequest).getId();
    }



    public String accept(String requestId) {

        CreatorRequests creatorRequest = creatorRequestRepository.findById(requestId)
                .orElseThrow(() -> new IllegalArgumentException("Request not found"));

        // check if the request is pending or rejected
        if (creatorRequest.getStatus() != PENDING && creatorRequest.getStatus() != REJECTED) {
            throw new IllegalArgumentException("Request cannot be accepted");
        }

        // accept the request
        creatorRequest.setStatus(CreatorRequestStatus.APPROVED);
        creatorRequestRepository.save(creatorRequest);

        // 1. Get the sender (User)
        User sender = creatorRequest.getUser();

        // 2. Fetch or create the CREATOR role
        Role creatorRole = roleRepository.findByName("CREATOR")
                .orElseGet(() -> {
                    Role newRole = new Role();
                    newRole.setName("CREATOR");
                    return roleRepository.save(newRole);
                });

        // 3. Add CREATOR role if not already present
        if (!sender.getRoles().contains(creatorRole)) {
            sender.getRoles().add(creatorRole);
            userRepository.save(sender); // 4. Save updated user
        }

        // SEND NOTIFICATION TO THE USER
        notificationService.notifyCreatorAccepted(sender.getId());

        notificationService.sendNotification(
                sender.getId(),
                NotificationMessage.builder()
                        .topic("Request Accepted")
                        .content("*Congratulations* Your request has been accepted, you are now a creator.")
                        .build()
        );

        return "Request accepted successfully";
    }


    public String reject(String requestId) {
        CreatorRequests creatorRequest = creatorRequestRepository.findById(requestId).orElseThrow(
                () -> new IllegalArgumentException("Request not found"));

        if (creatorRequest.getStatus() != PENDING && creatorRequest.getStatus() != APPROVED) {
            throw new IllegalArgumentException("Request cannot be rejected");
        }

        creatorRequest.setStatus(REJECTED);
        creatorRequestRepository.save(creatorRequest);

        User user = creatorRequest.getUser();
        Role creatorRole = roleRepository.findByName("CREATOR").orElse(null);

        if (creatorRole != null && user.getRoles().contains(creatorRole)) {
            user.getRoles().remove(creatorRole);
            userRepository.save(user);
        }

        return "Request rejected successfully";
    }


    public List<CrResponse> getAllRequests() {
        return creatorRequestRepository.findAll().stream()
                .map(creatorRequestMapper::toCrResponse).toList();
    }
}
