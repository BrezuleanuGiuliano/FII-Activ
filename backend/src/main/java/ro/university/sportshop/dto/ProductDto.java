package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record ProductDto(
        Integer productId,
        Integer categoryId,
        String categoryName,
        String name,
        String brand,
        String description,
        BigDecimal price,
        String levelTarget,
        Boolean active,
        LocalDateTime createdAt
) {
}
