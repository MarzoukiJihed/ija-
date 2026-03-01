package com.example.event_plateforme_backend.order;

import com.example.event_plateforme_backend.user.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface OrderRepository extends JpaRepository<Order, Long> {
    List<Order> findAllByUserIdOrderByCreatedAtDesc(Long userId);

    Optional<Order> findByOrderId(Long orderId);

    void deleteByOrderId(Long orderId);


    List<Order> findAllByEvent_EventId(Long eventId);
    //give all orders bu userid
    List<Order> findAllByUser_id(Long id);

}
