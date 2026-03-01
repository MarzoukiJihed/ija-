package com.example.event_plateforme_backend.user;

import com.example.event_plateforme_backend.creatorRequest.CrRequest;
import com.example.event_plateforme_backend.creatorRequest.CreatorRequestRepository;
import com.example.event_plateforme_backend.creatorRequest.CreatorRequests;
import com.example.event_plateforme_backend.order.Order;
import com.example.event_plateforme_backend.order.OrderRepository;
import com.example.event_plateforme_backend.role.Role;
import com.example.event_plateforme_backend.utils.ImageUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.List;

import static com.example.event_plateforme_backend.creatorRequest.CreatorRequestStatus.PENDING;

@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository repository;
    private final UserMapper userMapper;
    private final OrderRepository orderRepository;
    private final CreatorRequestRepository creatorRequestRepository;

    private final String uploadDir = System.getProperty("user.dir") + File.separator + "uploads" + File.separator + "users";


    public List<UserResponse> getAllUsers() {
        List<User> users = repository.findAll();
        return users.stream().map(userMapper::ToUserResponse).toList();
    }

    public User getUserByEmail(String email) {
        return repository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User Not Found!"));
    }

    public UserResponse getUserById(Long id) {
        User user = repository.findById(id).orElseThrow(() -> new RuntimeException("User Not Found!"));

        return userMapper.ToUserResponse(user);
    }

    public UserResponse updateUser(
            Long id,
            UpdateUserRequest request
    ) {
        User existingUser = repository.findById(id).orElseThrow(() -> new RuntimeException("User Not Found!"));

        if (request.getFirstName() != null) {
            existingUser.setFirstName(request.getFirstName());
        }
        if (request.getLastName() != null) {
            existingUser.setLastName(request.getLastName());
        }
        if (request.getPhoneNumber() != null) {
            existingUser.setPhoneNumber(request.getPhoneNumber());
        }
        if (request.getAddress() != null) {
            existingUser.setAddress(request.getAddress());
        }
        if (request.getGender() != null) {
            existingUser.setGender(request.getGender());
        }

        User updatedUser = repository.save(existingUser);
        return userMapper.ToUserResponse(updatedUser);
    }

    public List<UserResponse> getAllUsersExceptSelf(User user) {
        return repository.findAllByEmailNot(user.getName())
                .stream()
                .map(userMapper::ToUserResponse).toList();
    }

    @Transactional
    public void updateProfilePicture(Long id, MultipartFile profilePicture) throws IOException {
        var existingUser = repository.findById(id).orElseThrow(() -> new RuntimeException("User Not Found!"));

        if (profilePicture != null && !profilePicture.isEmpty()) {
            File directory = new File(uploadDir);
            if (!directory.exists()) {
                directory.mkdirs();
            }

            String profilePicturePath = uploadDir + File.separator
                    + ImageUtils.renameImageFile(profilePicture.getOriginalFilename());

            File file = new File(profilePicturePath);
            profilePicture.transferTo(file);

            existingUser.setProfilePicture(profilePicturePath.substring(uploadDir.length() + 1));
            repository.save(existingUser);
        }
    }

    public void deleteUsers(List<Long> ids) {

        try {
            repository.deleteAllById(ids);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }

    }

    public List<Order> getOrdersByUserId(Long id) {
        return orderRepository.findAllByUser_id(id);

    }

}
