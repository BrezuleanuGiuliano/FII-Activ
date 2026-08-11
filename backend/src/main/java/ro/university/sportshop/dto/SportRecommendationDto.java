package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record SportRecommendationDto(
        Integer recommendationId,
        Integer questionnaireId,
        Integer sportId,
        String sportName,
        String description,
        BigDecimal compatibilityScore,
        Integer rankPosition,
        String explanation,
        LocalDateTime generatedAt
) {
}
