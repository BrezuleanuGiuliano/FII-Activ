package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.ProfileDto;
import ro.university.sportshop.dto.ProfileUpdateRequest;
import ro.university.sportshop.jdbc.ProfileJdbcRepository;

@Service
public class ProfileService {
    private final UserService userService;
    private final ProfileJdbcRepository profileRepository;

    public ProfileService(UserService userService, ProfileJdbcRepository profileRepository) {
        this.userService = userService;
        this.profileRepository = profileRepository;
    }

    public ProfileDto getProfile(Integer userId) {
        userService.requireUser(userId);
        profileRepository.createEmptyProfile(userId);
        return profileRepository.findByUserId(userId)
                .orElseThrow(() -> new IllegalArgumentException("Profilul nu exista"));
    }

    public ProfileDto updateProfile(Integer userId, ProfileUpdateRequest request) {
        userService.requireUser(userId);
        return profileRepository.update(userId, request);
    }
}
