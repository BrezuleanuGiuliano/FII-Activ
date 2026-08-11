package ro.university.sportshop.dto;

import java.math.BigDecimal;

public record RevenueBySportReportDto(Integer sportId, String sportName, BigDecimal totalRevenue, Long orderCount) {
}
