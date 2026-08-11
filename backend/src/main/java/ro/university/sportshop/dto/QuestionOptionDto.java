package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record QuestionOptionDto(Integer optionId, String optionCode, String optionLabel, BigDecimal numericValue, Integer displayOrder) {
}
