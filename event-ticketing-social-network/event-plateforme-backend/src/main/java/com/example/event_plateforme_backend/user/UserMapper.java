package com.example.event_plateforme_backend.user;

import com.example.event_plateforme_backend.role.Role;
import com.example.event_plateforme_backend.utils.ImageUtils;
import org.springframework.stereotype.Service;

@Service
public class UserMapper {

    public UserResponse ToUserResponse(User user) {
        return UserResponse.builder()
                .id(user.getId())
                .firstName(user.getFirstName())
                .lastName(user.getLastName())
                .email(user.getEmail())
                .phoneNumber(user.getPhoneNumber())
                .address(user.getAddress())
                .gender(user.getGender())
                .profilePicture(
                        user.getProfilePicture() != null
                                ? ImageUtils.constructImageUrls(user.getProfilePicture().lines().toList(), "users").get(0)
                                : null
                )
                .roles(
                        user.getRoles().stream()
                                .map(Role::getName)
                                .toList()
                )
                .lastSeen(user.getLastSeen())
                .isOnline(user.isUserOnline())

                .build();
    }
}
