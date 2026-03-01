package com.example.event_plateforme_backend.creatorRequest;

import com.example.event_plateforme_backend.user.User;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("creator-requests")
@RequiredArgsConstructor
public class CreatorRequestController {

    private final CreatorRequestService creatorRequestService;

    @PostMapping("/send")
    public ResponseEntity<String> send(@AuthenticationPrincipal User user, @RequestBody CrRequest request) {
        try {
            String id = creatorRequestService.send(user, request);
            return ResponseEntity.status(HttpStatus.CREATED).body(id);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(e.getMessage());
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Something went wrong.");
        }
    }

    @PostMapping("/accept")
    // /accept?requestId=123
    public ResponseEntity<?> accept(@RequestParam("request-id") String requestId) {
        return ResponseEntity.ok(creatorRequestService.accept(requestId));
    }

    @PostMapping("/reject")
    public ResponseEntity<?> reject(@RequestParam("request-id") String requestId) {
        return ResponseEntity.ok(creatorRequestService.reject(requestId));
    }

    @GetMapping("/all")
    public ResponseEntity<List<CrResponse>> getAllRequests() {
        return ResponseEntity.ok(creatorRequestService.getAllRequests());
    }
}
