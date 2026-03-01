package com.example.event_plateforme_backend.follow;

import com.example.event_plateforme_backend.exception.UserNotFoundException;
import com.example.event_plateforme_backend.notification.DeviceToken;
import com.example.event_plateforme_backend.notification.DeviceTokenRepository;
import com.example.event_plateforme_backend.notification.FirebaseNotificationService;
import com.example.event_plateforme_backend.notification.NotificationMessage;
import com.example.event_plateforme_backend.user.User;
import com.example.event_plateforme_backend.user.UserMapper;
import com.example.event_plateforme_backend.user.UserRepository;
import com.example.event_plateforme_backend.user.UserResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FollowService {

    private final FollowRepository followRepository;
    private final UserRepository userRepository;
    private final DeviceTokenRepository deviceTokenRepository;
    private final FirebaseNotificationService firebaseNotificationService;
    private final UserMapper userMapper;

    public String followUser(Long followerId, Long followingId) {
        if (followRepository.findByFollowerIdAndFollowingId(followerId, followingId).isPresent()) {
            return "You are already following this user.";
        }

        User follower = userRepository.findById(followerId).orElseThrow(() -> new UserNotFoundException("User not found"));
        User following = userRepository.findById(followingId).orElseThrow(() -> new UserNotFoundException("User not found"));

        Follow follow = new Follow();
        follow.setFollower(follower);
        follow.setFollowing(following);
        followRepository.save(follow);

        // send a push notification to the user being followed

        sendFollowNotification(follower, following);
        return "You are now following " + following.fullName();
    }

    private void sendFollowNotification(User follower, User following) {
        DeviceToken token = deviceTokenRepository.findByUserId(following.getId())
                .orElse(null);

        if (token != null) {
            firebaseNotificationService.sendNotificationByToken(
                    NotificationMessage.builder()
                            .title("New Follower")
                            .body(follower.fullName() + " started following you.")
                            .image(userMapper.ToUserResponse(follower).getProfilePicture())
                            .recipientToken(token.getToken())
                            .data(
                                    Map.of(
                                                    "type", "follow",
                                                    "followerId", follower.getId().toString(),
                                                    "followerName", follower.fullName()
                                    )
                            )
                            .build()
            );
        }
        System.err.println("sending notification to " + following.fullName());
    }

    // prepare the notification message


    public String unfollowUser(Long followerId, Long followingId) {
        Optional<Follow> followOpt = followRepository.findByFollowerIdAndFollowingId(followerId, followingId);

        if (followOpt.isEmpty()) {
            return "You are not following this user.";
        }

        followRepository.delete(followOpt.get());
        return "You have unfollowed this user.";
    }

    public List<User> getFollowers(Long userId) {
        return followRepository.findByFollowingId(userId).stream()
                .map(Follow::getFollower)
                .collect(Collectors.toList());
    }


    public List<User> getFollowing(Long userId) {
        return followRepository.findByFollowerId(userId).stream()
                .map(Follow::getFollowing)
                .collect(Collectors.toList());
    }

    public boolean isFollowing(Long followerId, Long followingId) {
        return followRepository.findByFollowerIdAndFollowingId(followerId, followingId).isPresent();
    }
}
