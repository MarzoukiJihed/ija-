package com.example.event_plateforme_backend.user;

import com.example.event_plateforme_backend.creatorRequest.CrRequest;
import com.example.event_plateforme_backend.order.Order;
import com.example.event_plateforme_backend.utils.ImageUtils;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("users")
public class UserController {

    private final UserService service;
    private final UserRepository userRepository;

    public UserController(UserService service,
                          UserRepository userRepository) {
        this.service = service;
        this.userRepository = userRepository;
    }

    @GetMapping
    public ResponseEntity<List<UserResponse>> getAllUsers(
            @AuthenticationPrincipal User user
    ) {
        return ResponseEntity.ok(service.getAllUsersExceptSelf(user));
    }


    @GetMapping("/user/email/{email}")
    public ResponseEntity<User> getUserByEmail(@PathVariable String email) {
        return ResponseEntity.ok(service.getUserByEmail(email));
    }

    @GetMapping("/me")
    public ResponseEntity<UserResponse> getCurrentUser(@AuthenticationPrincipal User user) {
        UserResponse userResponse = service.getUserById(user.getId());
        return ResponseEntity.ok(userResponse);
    }

    @GetMapping("/user/id/{id}")
    public ResponseEntity<UserResponse> getUserById(@PathVariable Long id) {
        UserResponse userResponse = service.getUserById(id);
        return ResponseEntity.ok(userResponse);
    }

    @PatchMapping("/user/update/current")
    public ResponseEntity<UserResponse> updateCurrentUser(
            @AuthenticationPrincipal User user,
            @RequestBody UpdateUserRequest request
    ) {

        return ResponseEntity.ok(service.updateUser(
                user.getId(),
                request
        ));
    }

    @GetMapping("/images/{imageName}")
    public ResponseEntity<Resource> getEventImage(@PathVariable String imageName) throws IOException {

        Map<String, Object> imageData = ImageUtils.getImage(imageName, "users/");
        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(imageData.get("contentType").toString()))
                .body((Resource) imageData.get("name"));
    }

    @DeleteMapping("user/delete/profilePicture")
    public ResponseEntity<String> deleteImage(@AuthenticationPrincipal User user) {
        String imageName = user.getProfilePicture();
        ImageUtils.deleteImage(imageName, "users/");
        user.setProfilePicture(null);
        userRepository.save(user);
        return ResponseEntity.ok("Image deleted successfully");
    }

    @PatchMapping("/user/upload/profilePicture")
    public ResponseEntity<String> uploadImage(@AuthenticationPrincipal User user, @RequestParam("profile-picture") MultipartFile profilePicture) throws IOException {
        service.updateProfilePicture(user.getId(), profilePicture);
        return ResponseEntity.ok("Image uploaded successfully");
    }

    //delete user by list of ids
    @DeleteMapping("/user/delete/multiple")
    public ResponseEntity<String> deleteUsers(@RequestBody List<Long> ids) {
        service.deleteUsers(ids);
        return ResponseEntity.ok("Users deleted successfully");
    }

    // get all orders of user
    @GetMapping("/{id}/events-attended")
    public ResponseEntity<?> getOrdersByUserId(@PathVariable Long id) {
        List<Order> orders = service.getOrdersByUserId(id);

        return ResponseEntity.ok(orders.stream()
                .map(order -> order.getEvent().getEventId())
                .distinct()
                .count());
    }
}
