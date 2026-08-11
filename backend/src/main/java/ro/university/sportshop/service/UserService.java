package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.LoginRequest;
import ro.university.sportshop.dto.RegisterRequest;
import ro.university.sportshop.dto.UserDto;
import ro.university.sportshop.exception.NotFoundException;
import ro.university.sportshop.jdbc.ProfileJdbcRepository;
import ro.university.sportshop.jdbc.UserJdbcRepository;

@Service
public class UserService {
    private final UserJdbcRepository userRepository;
    private final ProfileJdbcRepository profileRepository;

    public UserService(UserJdbcRepository userRepository, ProfileJdbcRepository profileRepository) {
        this.userRepository = userRepository;
        this.profileRepository = profileRepository;
    }

    public UserDto register(RegisterRequest request) {
        userRepository.findByEmail(request.email()).ifPresent(user -> {
            throw new IllegalArgumentException("Email deja folosit");
        });
        UserDto user = userRepository.createUser(request.email(), hashForDemo(request.password()), request.fullName());
        profileRepository.createEmptyProfile(user.userId());
        return user;
    }

    public UserDto login(LoginRequest request) {
        if (!userRepository.credentialsMatch(request.email(), hashForDemo(request.password()))) {
            throw new IllegalArgumentException("Email sau parola invalida");
        }
        return userRepository.findByEmail(request.email()).orElseThrow();
    }

    public UserDto requireUser(Integer userId) {
        if (userId == null) {
            throw new IllegalArgumentException("Parametrul userId este obligatoriu");
        }
        return userRepository.findById(userId).orElseThrow(() -> new NotFoundException("Utilizatorul nu exista"));
    }

    private String hashForDemo(String password) {
        return "demo:" + password;
    }
}
