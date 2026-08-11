package ro.university.sportshop.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;

public record ProductCreateRequest(
        @NotNull Integer categoryId,
        @NotBlank @Size(max = 180) String name,
        @NotBlank @Size(max = 100) String brand,
        @Size(max = 500) String description,
        @NotNull @PositiveOrZero BigDecimal price,
        @NotBlank String levelTarget,
        Boolean active
) {
}
