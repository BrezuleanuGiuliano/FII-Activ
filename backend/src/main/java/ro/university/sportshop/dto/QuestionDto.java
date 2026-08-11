package ro.university.sportshop.dto;

import java.util.List;

public record QuestionDto(
        Integer questionId,
        String dimensionCode,
        String questionText,
        Boolean required,
        Integer displayOrder,
        List<QuestionOptionDto> options
) {
}
