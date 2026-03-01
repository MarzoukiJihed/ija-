package com.example.event_plateforme_backend.creatorRequest;

import com.example.event_plateforme_backend.user.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface CreatorRequestRepository extends JpaRepository<CreatorRequests, String> {
    List<CreatorRequests> findByUser(User user);

    Optional<CreatorRequests> findByIdAndStatus(String id, CreatorRequestStatus status);

    List<CreatorRequests> findByStatus(CreatorRequestStatus status);
}
