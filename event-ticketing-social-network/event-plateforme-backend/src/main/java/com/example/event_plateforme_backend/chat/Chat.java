package com.example.event_plateforme_backend.chat;

import com.example.event_plateforme_backend.event.Event;
import com.example.event_plateforme_backend.message.Message;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.utils.ImageUtils;
import jakarta.persistence.*;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.jpa.domain.support.AuditingEntityListener;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Set;

import static com.example.event_plateforme_backend.message.MessageState.SENT;
import static com.example.event_plateforme_backend.message.MessageType.TEXT;
import static jakarta.persistence.GenerationType.UUID;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Table(name= "chat")
@EntityListeners(AuditingEntityListener.class)
@NamedQuery(name = ChatConstants.FIND_CHAT_BY_SENDER_ID,
        query = "SELECT DISTINCT c FROM Chat c WHERE c.sender.id = :senderId OR c.recipient.id = :senderId ORDER BY createdAt DESC"
)
@NamedQuery(name = ChatConstants.FIND_CHAT_BY_SENDER_ID_AND_RECEIVER,
        query = "SELECT DISTINCT c FROM Chat c WHERE (c.sender.id = :senderId AND c.recipient.id = :recipientId) OR (c.sender.id = :recipientId AND c.recipient.id = :senderId) ORDER BY createdAt DESC"
)
public class Chat {
    @Id
    @GeneratedValue(strategy = UUID)
    private String id;
    @ManyToOne
    @JoinColumn(name = "sender_id")
    private User sender;
    @ManyToOne
    @JoinColumn(name = "recipient_id")
    private User recipient;
    @OneToMany(mappedBy = "chat", fetch = FetchType.EAGER)
    @OrderBy("createdAt desc")
    private List<Message> messages;

    @CreatedDate
    @Column(nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate()
    @Column(insertable = false)
    private LocalDateTime lastModifiedAt;

    @Transient
    public String getChatName(String senderId) {
        if (sender.getId().toString().equals(senderId)) {
            return recipient.getFullName(); // show the other person
        }
        return sender.getFullName();
    }

    @Transient
    public String getChatImage(String senderId) {
        if (sender.getId().toString().equals(senderId)) {
            return recipient.getProfilePicture() != null
                    ? ImageUtils.constructImageUrls(
                    recipient.getProfilePicture()
                            .lines()
                            .toList(), "users").get(0)
                    : null ;
        } else {
            return sender.getProfilePicture() != null
                    ? ImageUtils.constructImageUrls(
                    sender.getProfilePicture()
                            .lines()
                            .toList(), "users").get(0)
                    : null ;
        }
    }

    @Transient
    public String getTargetChatName(String senderId) {
        if (sender.getId().equals(senderId)) {
            return sender.getFirstName() + " " + sender.getLastName();
        }
        return recipient.getFirstName() + " " + recipient.getLastName();
    }

    @Transient
    public Long getUnreadMessagesCount(final String senderId) {
        return messages.stream()
                .filter(message -> message.getReceiverId().equals(senderId))
                .filter(message -> message.getState() == SENT)
                .count();
    }

    @Transient
    public String getLastMessage() {
        if (messages != null && !messages.isEmpty()) {
            if (messages.get(0).getType() != TEXT) {
                return "Attachment";
            }
            return messages.get(0).getContent();
        }
        return null;
    }

    @Transient
    public LocalDateTime getLastMessageTime() {
        if (messages != null && !messages.isEmpty()) {
            return messages.get(0).getCreatedAt();
        }
        return null;
    }
}
