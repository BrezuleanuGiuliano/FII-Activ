package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public record OrderDto(
        Integer orderId,
        Integer userId,
        Integer packageId,
        String status,
        BigDecimal totalAmount,
        LocalDateTime createdAt,
        List<OrderItemDto> items
) {
}
