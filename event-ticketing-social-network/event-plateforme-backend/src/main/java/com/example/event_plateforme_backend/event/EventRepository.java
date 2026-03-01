package com.example.event_plateforme_backend.event;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface EventRepository extends JpaRepository<Event, Long>, JpaSpecificationExecutor<Event> {
    List<Event> findEventsByEventOrganizerId(Long userId);

    @Query("select distinct e.eventCategory from Event e")
    List<String> findDistinctEventCategories();

}
