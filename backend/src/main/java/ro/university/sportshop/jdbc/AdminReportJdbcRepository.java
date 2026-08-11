package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.*;

import java.util.List;

@Repository
public class AdminReportJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    public AdminReportJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<TopSportReportDto> topSports() {
        return jdbcTemplate.query("""
                SELECT sport_id, sport_name, recommendation_count, average_score
                FROM v_top_recommended_sports
                """, (rs, rowNum) -> new TopSportReportDto(
                rs.getInt("sport_id"), rs.getString("sport_name"),
                rs.getLong("recommendation_count"), rs.getBigDecimal("average_score")));
    }

    public List<RevenueBySportReportDto> revenueBySport() {
        return jdbcTemplate.query("""
                SELECT sport_id, sport_name, total_revenue, order_count
                FROM v_revenue_by_sport
                """, (rs, rowNum) -> new RevenueBySportReportDto(
                rs.getInt("sport_id"), rs.getString("sport_name"),
                rs.getBigDecimal("total_revenue"), rs.getLong("order_count")));
    }

    public List<UserLevelDistributionDto> userLevelDistribution() {
        return jdbcTemplate.query("""
                SELECT calculated_level, questionnaire_count, user_count
                FROM v_user_level_distribution
                """, (rs, rowNum) -> new UserLevelDistributionDto(
                rs.getString("calculated_level"), rs.getLong("questionnaire_count"), rs.getLong("user_count")));
    }

    public List<LowStockProductDto> lowStockProducts() {
        return jdbcTemplate.query("""
                SELECT product_id, product_name, category_name, quantity, min_quantity, updated_at
                FROM v_low_stock_products
                """, (rs, rowNum) -> new LowStockProductDto(
                rs.getInt("product_id"), rs.getString("product_name"), rs.getString("category_name"),
                rs.getInt("quantity"), rs.getInt("min_quantity"), rs.getTimestamp("updated_at").toLocalDateTime()));
    }

    public BudgetVsOrderValueDto budgetVsOrderValue() {
        return jdbcTemplate.queryForObject("""
                SELECT average_declared_budget, average_order_value, average_difference, questionnaire_count, order_count
                FROM v_budget_vs_order_value
                """, (rs, rowNum) -> new BudgetVsOrderValueDto(
                rs.getBigDecimal("average_declared_budget"), rs.getBigDecimal("average_order_value"),
                rs.getBigDecimal("average_difference"), rs.getLong("questionnaire_count"), rs.getLong("order_count")));
    }

    public List<RecommendationConversionDto> recommendationConversion() {
        return jdbcTemplate.query("""
                SELECT sport_id, sport_name, recommendation_count, generated_package_count, order_count, conversion_percent
                FROM v_recommendation_to_order_conversion
                """, (rs, rowNum) -> new RecommendationConversionDto(
                rs.getInt("sport_id"), rs.getString("sport_name"), rs.getLong("recommendation_count"),
                rs.getLong("generated_package_count"), rs.getLong("order_count"), rs.getBigDecimal("conversion_percent")));
    }
}
