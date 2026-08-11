package ro.university.sportshop.dto;

import java.time.LocalDateTime;

public record InventoryDto(
        Integer inventoryId,
        Integer productId,
        String productName,
        Integer quantity,
        Integer minQuantity,
        LocalDateTime updatedAt
) {
}
