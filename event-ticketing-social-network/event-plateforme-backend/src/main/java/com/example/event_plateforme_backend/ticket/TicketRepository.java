package com.example.event_plateforme_backend.ticket;

import com.example.event_plateforme_backend.event.Event;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface TicketRepository extends JpaRepository<Ticket, Long> {

    List<Ticket> findAllByEvent_EventId(Long eventId);


    @Query("SELECT MIN(t.price) FROM Ticket t")
    Double findMinPrice();

    @Query("SELECT MAX(t.price) FROM Ticket t")
    Double findMaxPrice();

    //get the number of rmaining tickets





}
