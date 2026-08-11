package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record OrderItemDto(
        Integer orderItemId,
        Integer productId,
        String productName,
        Integer quantity,
        BigDecimal unitPrice
) {
}
