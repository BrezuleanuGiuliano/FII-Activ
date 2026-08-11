package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record BudgetVsOrderValueDto(
        BigDecimal averageDeclaredBudget,
        BigDecimal averageOrderValue,
        BigDecimal averageDifference,
        Long questionnaireCount,
        Long orderCount
) {
}
