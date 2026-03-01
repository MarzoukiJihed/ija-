package com.example.event_plateforme_backend.event;


import com.example.event_plateforme_backend.chatBot.ChatBotQuestionAnswer;
import com.example.event_plateforme_backend.ticket.Ticket;
import com.example.event_plateforme_backend.user.User;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Entity
@Table(name = "events")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Event {

    @Id    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long eventId;
    private String eventTitle;
    private String eventDescription;
    private String eventStartDate;
    private String eventEndDate;
    private String eventLocation;
    private String eventCategory;
    @ElementCollection
    @CollectionTable(name = "event_images", joinColumns = @JoinColumn(name = "event_id"))
    @Column(name = "image_path")
    private List<String> eventImages;

    @OneToMany(mappedBy = "event", cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonIgnore
    private List<Ticket> tickets;
    @ManyToOne
    @JoinColumn(name = "organizer_id", nullable = false)
    @JsonIgnore
    private User eventOrganizer;


    @OneToMany(mappedBy = "eventId", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ChatBotQuestionAnswer> chatBotQuestionAnswer = new ArrayList<>();

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
            name = "event_participants",
            joinColumns = @JoinColumn(name = "event_id"),
            inverseJoinColumns = @JoinColumn(name = "user_id")
    )
    private Set<User> eventParticipants = new HashSet<>();
}
