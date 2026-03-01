package com.example.event_plateforme_backend.order;

import com.example.event_plateforme_backend.user.User;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("order")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }


    @PostMapping("/create")
    public ResponseEntity<String> createOrder(@RequestBody OrderRequest orderRequest, @AuthenticationPrincipal User owner) {
        String orderId = orderService.createOrder(orderRequest, owner.getEmail()).toString();
        return ResponseEntity.ok().body(orderId);
    }

    @GetMapping("/allOrders")
    public ResponseEntity<List<OrderResponse>> getAllOrders(@AuthenticationPrincipal User user) {
        List<Order> orders = orderService.getAllOrders(user.getId());
        List<OrderResponse> orderResponses = new ArrayList<>();
        for (Order order : orders) {
            OrderResponse orderResponse = new OrderResponse(order);
            orderResponses.add(orderResponse);
        }
        return ResponseEntity.ok(orderResponses);
    }
}
