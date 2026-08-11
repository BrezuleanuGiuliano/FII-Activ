package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import ro.university.sportshop.dto.*;

import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Repository
public class QuestionnaireJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<QuestionnaireDto> QUESTIONNAIRE_MAPPER = (rs, rowNum) -> new QuestionnaireDto(
            rs.getInt("questionnaire_id"),
            rs.getInt("user_id"),
            rs.getString("status"),
            rs.getString("calculated_level"),
            rs.getBigDecimal("estimated_budget"),
            rs.getTimestamp("submitted_at") == null ? null : rs.getTimestamp("submitted_at").toLocalDateTime(),
            rs.getTimestamp("created_at").toLocalDateTime()
    );

    public QuestionnaireJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<QuestionDto> findActiveQuestionsWithOptions() {
        List<Map<String, Object>> rows = jdbcTemplate.queryForList("""
                SELECT q.question_id, q.dimension_code, q.question_text, q.required, q.display_order,
                       qo.option_id, qo.option_code, qo.option_label, qo.numeric_value, qo.display_order AS option_order
                FROM question q
                JOIN question_option qo ON qo.question_id = q.question_id
                WHERE q.active = TRUE
                ORDER BY q.display_order, qo.display_order
                """);
        Map<Integer, QuestionBuilder> builders = new LinkedHashMap<>();
        for (Map<String, Object> row : rows) {
            Integer questionId = (Integer) row.get("question_id");
            builders.computeIfAbsent(questionId, id -> new QuestionBuilder(
                    id,
                    (String) row.get("dimension_code"),
                    (String) row.get("question_text"),
                    (Boolean) row.get("required"),
                    (Integer) row.get("display_order")
            )).options.add(new QuestionOptionDto(
                    (Integer) row.get("option_id"),
                    (String) row.get("option_code"),
                    (String) row.get("option_label"),
                    (java.math.BigDecimal) row.get("numeric_value"),
                    (Integer) row.get("option_order")
            ));
        }
        return builders.values().stream().map(QuestionBuilder::toDto).toList();
    }

    @Transactional
    public QuestionnaireDto createQuestionnaire(Integer userId, QuestionnaireCreateRequest request) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement("""
                    INSERT INTO questionnaire (user_id, status, estimated_budget, submitted_at)
                    VALUES (?, 'COMPLETED', ?, NOW())
                    """, new String[]{"questionnaire_id"});
            ps.setInt(1, userId);
            ps.setBigDecimal(2, request.estimatedBudget());
            return ps;
        }, keyHolder);
        Integer questionnaireId = keyHolder.getKey().intValue();
        saveAnswers(questionnaireId, request.answers());
        return findById(questionnaireId).orElseThrow();
    }

    public void saveAnswers(Integer questionnaireId, List<AnswerRequest> answers) {
        for (AnswerRequest answer : answers) {
            int inserted = jdbcTemplate.update("""
                    INSERT INTO questionnaire_answer (questionnaire_id, question_id, option_id)
                    SELECT ?, ?, qo.option_id
                    FROM question_option qo
                    WHERE qo.option_id = ? AND qo.question_id = ?
                    """, questionnaireId, answer.questionId(), answer.optionId(), answer.questionId());
            if (inserted == 0) {
                throw new IllegalArgumentException("Optiunea nu apartine intrebarii selectate");
            }
        }
    }

    public List<QuestionnaireDto> findHistoryByUserId(Integer userId) {
        return jdbcTemplate.query("""
                SELECT questionnaire_id, user_id, status, calculated_level, estimated_budget, submitted_at, created_at
                FROM questionnaire
                WHERE user_id = ?
                ORDER BY created_at DESC
                """, QUESTIONNAIRE_MAPPER, userId);
    }

    public boolean isOwner(Integer questionnaireId, Integer userId) {
        Integer count = jdbcTemplate.queryForObject("""
                SELECT COUNT(*) FROM questionnaire
                WHERE questionnaire_id = ? AND user_id = ?
                """, Integer.class, questionnaireId, userId);
        return count != null && count > 0;
    }

    public Optional<QuestionnaireDto> findById(Integer questionnaireId) {
        return jdbcTemplate.query("""
                SELECT questionnaire_id, user_id, status, calculated_level, estimated_budget, submitted_at, created_at
                FROM questionnaire WHERE questionnaire_id = ?
                """, QUESTIONNAIRE_MAPPER, questionnaireId).stream().findFirst();
    }

    private static class QuestionBuilder {
        private final Integer questionId;
        private final String dimensionCode;
        private final String questionText;
        private final Boolean required;
        private final Integer displayOrder;
        private final List<QuestionOptionDto> options = new ArrayList<>();

        private QuestionBuilder(Integer questionId, String dimensionCode, String questionText, Boolean required, Integer displayOrder) {
            this.questionId = questionId;
            this.dimensionCode = dimensionCode;
            this.questionText = questionText;
            this.required = required;
            this.displayOrder = displayOrder;
        }

        private QuestionDto toDto() {
            return new QuestionDto(questionId, dimensionCode, questionText, required, displayOrder, options);
        }
    }
}
