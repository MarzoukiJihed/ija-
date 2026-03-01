package com.example.event_plateforme_backend.follow;

import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserMapper;
import com.example.event_plateforme_backend.user.UserResponse;
import com.example.event_plateforme_backend.utils.ImageUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("follow")
@RequiredArgsConstructor
public class FollowController {

    private final FollowService followService;
    private final UserMapper userMapper;

    @PostMapping("/{followingId}")
    public ResponseEntity<String> followUser(
            @PathVariable Long followingId,
            @AuthenticationPrincipal User currentUser
    ) {

        Long followerId = currentUser.getId(); // assuming your custom UserDetails has getId()
        return ResponseEntity.ok(followService.followUser(followerId, followingId));
    }

    @DeleteMapping("/{followingId}")
    public ResponseEntity<String> unfollowUser(
            @PathVariable Long followingId,
            @AuthenticationPrincipal User currentUser) {

        Long followerId = currentUser.getId(); // assuming your custom UserDetails has getId()
        return ResponseEntity.ok(followService.unfollowUser(followerId, followingId));
    }


    @GetMapping("/followers/{userId}")
    public ResponseEntity<List<UserResponse>> getFollowers(@PathVariable Long userId) {
        List<UserResponse> followers = followService.getFollowers(userId).stream().map(userMapper::ToUserResponse).toList();
        return ResponseEntity.ok(followers);
    }

    @GetMapping("/following/{userId}")
    public ResponseEntity<List<UserResponse>> getFollowing(@PathVariable Long userId) {
        List<UserResponse> following = followService.getFollowing(userId).stream().map(userMapper::ToUserResponse).toList();
        return ResponseEntity.ok(following);
    }

    @GetMapping("/isFollowing/{followingId}")
    public ResponseEntity<Boolean> isFollowing(@RequestParam Long followerId, @PathVariable Long followingId) {
        return ResponseEntity.ok(followService.isFollowing(followerId, followingId));
    }
}
