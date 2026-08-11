package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public record EquipmentPackageDto(
        Integer packageId,
        Integer userId,
        Integer questionnaireId,
        Integer sportId,
        String sportName,
        String userLevel,
        BigDecimal totalPrice,
        BigDecimal budgetFitScore,
        LocalDateTime createdAt,
        List<PackageItemDto> items
) {
}
