package ro.university.sportshop.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

public record InventoryUpdateRequest(@NotNull @Min(0) Integer quantity, @NotNull @Min(0) Integer minQuantity) {
}
