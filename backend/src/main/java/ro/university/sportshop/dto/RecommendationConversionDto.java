package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record RecommendationConversionDto(
        Integer sportId,
        String sportName,
        Long recommendationCount,
        Long generatedPackageCount,
        Long orderCount,
        BigDecimal conversionPercent
) {
}
