package ro.university.sportshop.dto;

import java.time.LocalDateTime;

public record LowStockProductDto(
        Integer productId,
        String productName,
        String categoryName,
        Integer quantity,
        Integer minQuantity,
        LocalDateTime updatedAt
) {
}
