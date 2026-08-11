package ro.university.sportshop.controller;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.ProfileDto;
import ro.university.sportshop.dto.ProfileUpdateRequest;
import ro.university.sportshop.service.ProfileService;

@RestController
@RequestMapping("/api/profile")
public class ProfileController {
    private final ProfileService profileService;

    public ProfileController(ProfileService profileService) {
        this.profileService = profileService;
    }

    @GetMapping
    public ProfileDto getProfile(@RequestParam Integer userId) {
        return profileService.getProfile(userId);
    }

    @PutMapping
    public ProfileDto updateProfile(@RequestParam Integer userId, @Valid @RequestBody ProfileUpdateRequest request) {
        return profileService.updateProfile(userId, request);
    }
}
