package ro.university.sportshop.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.PositiveOrZero;
import java.math.BigDecimal;
import java.util.List;

public record QuestionnaireCreateRequest(
        @PositiveOrZero BigDecimal estimatedBudget,
        @NotEmpty @Valid List<AnswerRequest> answers
) {
}
