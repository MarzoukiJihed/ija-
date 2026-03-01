package com.example.event_plateforme_backend.creatorRequest;

import com.example.event_plateforme_backend.user.UserMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class CreatorRequestMapper {
    private final UserMapper userMapper;
    public CrResponse toCrResponse(CreatorRequests creatorRequest) {
        return CrResponse.builder()
                .id(creatorRequest.getId())
                .reason(creatorRequest.getReason())
                .user(userMapper.ToUserResponse(creatorRequest.getUser()))
                .status(creatorRequest.getStatus().name())
                .createdAt(creatorRequest.getCreatedAt())
                .build();
    }
}
