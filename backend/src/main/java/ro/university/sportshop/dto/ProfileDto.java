package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

public record ProfileDto(
        Integer profileId,
        Integer userId,
        String email,
        String fullName,
        String firstName,
        String lastName,
        LocalDate birthDate,
        String gender,
        Integer heightCm,
        BigDecimal weightKg,
        String city,
        String phone,
        String occupation,
        LocalDateTime updatedAt
) {
}
