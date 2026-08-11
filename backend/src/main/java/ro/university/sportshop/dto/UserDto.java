package ro.university.sportshop.dto;

import java.time.LocalDateTime;

public record UserDto(Integer userId, String email, String fullName, String role, String status, LocalDateTime createdAt) {
}
