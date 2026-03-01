package com.example.event_plateforme_backend.notification;

import com.example.event_plateforme_backend.user.User;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("notifications")
@RequiredArgsConstructor
public class NotificationController {
    private final NotificationRepository notificationRepository;
    private final DeviceTokenRepository deviceTokenRepository;

    @GetMapping("/all")
    public List<Notification> getNotifications(@AuthenticationPrincipal User user) {
        return notificationRepository.findByReceiverIdOrderByCreatedAtAsc(user.getId());
    }

    @PostMapping("/device-token")
    public ResponseEntity<?> saveDeviceToken(@RequestBody Map<String, String> payload, @AuthenticationPrincipal User user) {
        String token = payload.get("deviceToken");

        deviceTokenRepository.findByUserId(user.getId()).ifPresentOrElse(existing -> {
            existing.setToken(token);
            deviceTokenRepository.save(existing);
        }, () -> {
            DeviceToken newToken = new DeviceToken();
            newToken.setUser(user);
            newToken.setToken(token);
            deviceTokenRepository.save(newToken);
        });

        return ResponseEntity.ok().build();
    }


}
