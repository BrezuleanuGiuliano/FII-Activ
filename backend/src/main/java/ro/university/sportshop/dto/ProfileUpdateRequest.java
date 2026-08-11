package ro.university.sportshop.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.LocalDate;

public record ProfileUpdateRequest(
        LocalDate birthDate,
        @Size(max = 30) String gender,
        @Min(80) @Max(240) Integer heightCm,
        @DecimalMin("25.00") BigDecimal weightKg,
        @Size(max = 100) String city,
        @Size(max = 40) String phone,
        @Size(max = 120) String occupation
) {
}
