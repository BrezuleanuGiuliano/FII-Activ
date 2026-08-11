package ro.university.sportshop.dto;

import jakarta.validation.constraints.NotNull;

public record GeneratePackageRequest(@NotNull Integer questionnaireId, @NotNull Integer sportId) {
}
