package ro.university.sportshop.dto;

import jakarta.validation.constraints.NotNull;

public record AnswerRequest(@NotNull Integer questionId, @NotNull Integer optionId) {
}
