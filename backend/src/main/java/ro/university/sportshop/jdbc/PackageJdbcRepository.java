package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.EquipmentPackageDto;
import ro.university.sportshop.dto.PackageItemDto;

import java.util.List;
import java.util.Optional;

@Repository
public class PackageJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<PackageHeader> PACKAGE_MAPPER = (rs, rowNum) -> new PackageHeader(
            rs.getInt("package_id"),
            rs.getInt("user_id"),
            rs.getInt("questionnaire_id"),
            rs.getInt("sport_id"),
            rs.getString("sport_name"),
            rs.getString("user_level"),
            rs.getBigDecimal("total_price"),
            rs.getBigDecimal("budget_fit_score"),
            rs.getTimestamp("created_at").toLocalDateTime()
    );

    private static final RowMapper<PackageItemDto> ITEM_MAPPER = (rs, rowNum) -> new PackageItemDto(
            rs.getInt("package_item_id"),
            rs.getInt("product_id"),
            rs.getString("product_name"),
            rs.getString("category_name"),
            rs.getInt("quantity"),
            rs.getBigDecimal("unit_price"),
            rs.getBoolean("mandatory")
    );

    public PackageJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Integer callGenerateEquipmentPackage(Integer userId, Integer questionnaireId, Integer sportId) {
        return jdbcTemplate.queryForObject(
                "SELECT generate_equipment_package(?, ?, ?)",
                Integer.class,
                userId,
                questionnaireId,
                sportId
        );
    }

    public Optional<EquipmentPackageDto> findPackageById(Integer packageId) {
        Optional<PackageHeader> header = jdbcTemplate.query("""
                SELECT ep.package_id, ep.user_id, ep.questionnaire_id, ep.sport_id, s.name AS sport_name,
                       ep.user_level, ep.total_price, ep.budget_fit_score, ep.created_at
                FROM equipment_package ep
                JOIN sport s ON s.sport_id = ep.sport_id
                WHERE ep.package_id = ?
                """, PACKAGE_MAPPER, packageId).stream().findFirst();
        return header.map(h -> h.toDto(findPackageItems(packageId)));
    }

    public List<PackageItemDto> findPackageItems(Integer packageId) {
        return jdbcTemplate.query("""
                SELECT pi.package_item_id, pi.product_id, p.name AS product_name, pc.name AS category_name,
                       pi.quantity, pi.unit_price, pi.mandatory
                FROM package_item pi
                JOIN product p ON p.product_id = pi.product_id
                JOIN product_category pc ON pc.category_id = p.category_id
                WHERE pi.package_id = ?
                ORDER BY pi.mandatory DESC, pc.name, p.name
                """, ITEM_MAPPER, packageId);
    }

    private record PackageHeader(
            Integer packageId,
            Integer userId,
            Integer questionnaireId,
            Integer sportId,
            String sportName,
            String userLevel,
            java.math.BigDecimal totalPrice,
            java.math.BigDecimal budgetFitScore,
            java.time.LocalDateTime createdAt
    ) {
        EquipmentPackageDto toDto(List<PackageItemDto> items) {
            return new EquipmentPackageDto(packageId, userId, questionnaireId, sportId, sportName, userLevel,
                    totalPrice, budgetFitScore, createdAt, items);
        }
    }
}
