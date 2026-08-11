package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.*;
import ro.university.sportshop.jdbc.AdminReportJdbcRepository;

import java.util.List;

@Service
public class AdminReportService {
    private final AdminReportJdbcRepository reportRepository;

    public AdminReportService(AdminReportJdbcRepository reportRepository) {
        this.reportRepository = reportRepository;
    }

    public List<TopSportReportDto> topSports() {
        return reportRepository.topSports();
    }

    public List<RevenueBySportReportDto> revenueBySport() {
        return reportRepository.revenueBySport();
    }

    public List<UserLevelDistributionDto> userLevelDistribution() {
        return reportRepository.userLevelDistribution();
    }

    public List<LowStockProductDto> lowStockProducts() {
        return reportRepository.lowStockProducts();
    }

    public BudgetVsOrderValueDto budgetVsOrderValue() {
        return reportRepository.budgetVsOrderValue();
    }

    public List<RecommendationConversionDto> recommendationConversion() {
        return reportRepository.recommendationConversion();
    }
}
