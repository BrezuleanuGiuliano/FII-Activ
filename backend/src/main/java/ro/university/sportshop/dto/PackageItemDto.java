package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record PackageItemDto(
        Integer packageItemId,
        Integer productId,
        String productName,
        String categoryName,
        Integer quantity,
        BigDecimal unitPrice,
        Boolean mandatory
) {
}
