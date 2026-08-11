package ro.university.sportshop.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record QuestionnaireDto(
        Integer questionnaireId,
        Integer userId,
        String status,
        String calculatedLevel,
        BigDecimal estimatedBudget,
        LocalDateTime submittedAt,
        LocalDateTime createdAt
) {
}
