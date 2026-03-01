package com.example.event_plateforme_backend.notification;

import com.google.firebase.messaging.FirebaseMessaging;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class NotificationService {

    private final NotificationRepository notificationRepository;
    private final SimpMessagingTemplate messagingTemplate;

    // for local in-app realtime notification
    public void sendNotification(
            Long receiverId,
            NotificationMessage notificationMessage
    ) {
        Notification notification = Notification.builder()
                .receiverId(receiverId)
                .topic(notificationMessage.getTopic())
                .content(notificationMessage.getContent())
                .build();
        notificationRepository.save(notification);
        messagingTemplate.convertAndSendToUser(
                receiverId.toString(),
                "/notifications",
                notificationMessage
        );
    }

    public void sendMessageNotification(
            Long receiverId,
            NotificationMessage notificationMessage
    ) {
        Notification notification = Notification.builder()
                .receiverId(receiverId)
                .topic(notificationMessage.getTopic())
                .content(notificationMessage.getContent())
                .build();
        notificationRepository.save(notification);
        messagingTemplate.convertAndSendToUser(
                receiverId.toString(),
                "/chat",
                notificationMessage
        );
    }

    public void notifyCreatorAccepted(Long creatorId) {
        messagingTemplate.convertAndSendToUser(
                creatorId.toString(),
                "/creator-status",
                "GRANTED"
        );
    }

}
