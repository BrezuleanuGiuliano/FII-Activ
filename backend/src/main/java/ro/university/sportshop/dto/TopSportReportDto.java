package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record TopSportReportDto(Integer sportId, String sportName, Long recommendationCount, BigDecimal averageScore) {
}
