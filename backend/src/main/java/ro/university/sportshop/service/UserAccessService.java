package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.UserDto;
import ro.university.sportshop.exception.ForbiddenException;

@Service
public class UserAccessService {
    private final UserService userService;

    public UserAccessService(UserService userService) {
        this.userService = userService;
    }

    public UserDto requireAdmin(Integer userId) {
        if (userId == null) {
            throw new ForbiddenException("Access denied. Admin role required.");
        }
        UserDto user = userService.requireUser(userId);
        if (!"ADMIN".equals(user.role())) {
            throw new ForbiddenException("Access denied. Admin role required.");
        }
        return user;
    }

    public UserDto requireCustomerUser(Integer userId) {
        if (userId == null) {
            throw new IllegalArgumentException("Parametrul userId este obligatoriu");
        }
        UserDto user = userService.requireUser(userId);
        if (!"USER".equals(user.role())) {
            throw new ForbiddenException("Only USER accounts can place orders.");
        }
        return user;
    }
}
