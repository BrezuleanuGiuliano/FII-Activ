package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.SportRecommendationDto;

import java.util.List;

@Repository
public class RecommendationJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<SportRecommendationDto> RECOMMENDATION_MAPPER = (rs, rowNum) -> new SportRecommendationDto(
            rs.getInt("recommendation_id"),
            rs.getInt("questionnaire_id"),
            rs.getInt("sport_id"),
            rs.getString("sport_name"),
            rs.getString("description"),
            rs.getBigDecimal("compatibility_score"),
            rs.getInt("rank_position"),
            rs.getString("explanation"),
            rs.getTimestamp("generated_at").toLocalDateTime()
    );

    public RecommendationJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void callGenerateSportRecommendations(Integer questionnaireId) {
        jdbcTemplate.query("SELECT generate_sport_recommendations(?)", rs -> {
        }, questionnaireId);
    }

    public List<SportRecommendationDto> findByQuestionnaireId(Integer questionnaireId) {
        return jdbcTemplate.query("""
                SELECT sr.recommendation_id, sr.questionnaire_id, sr.sport_id,
                       s.name AS sport_name, s.description, sr.compatibility_score,
                       sr.rank_position, sr.explanation, sr.generated_at
                FROM sport_recommendation sr
                JOIN sport s ON s.sport_id = sr.sport_id
                WHERE sr.questionnaire_id = ?
                ORDER BY sr.rank_position
                """, RECOMMENDATION_MAPPER, questionnaireId);
    }
}
