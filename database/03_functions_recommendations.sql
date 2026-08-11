-- Functii PL/pgSQL pentru recomandari sportive.

CREATE OR REPLACE FUNCTION determine_user_level(p_questionnaire_id INT)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
DECLARE
    v_exists BOOLEAN;
    v_answer_count INT;
    v_experience NUMERIC := 0;
    v_frequency NUMERIC := 0;
    v_effort NUMERIC := 0;
    v_technical NUMERIC := 0;
    v_competition NUMERIC := 0;
    v_total NUMERIC := 0;
BEGIN
    SELECT EXISTS (
        SELECT 1
        FROM questionnaire
        WHERE questionnaire_id = p_questionnaire_id
          AND status = 'COMPLETED'
    ) INTO v_exists;

    IF NOT v_exists THEN
        RAISE EXCEPTION 'INCOMPLETE_QUESTIONNAIRE: Chestionarul nu este complet';
    END IF;

    SELECT COUNT(DISTINCT q.dimension_code),
           COALESCE(MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'EXPERIENCE'), 0),
           COALESCE(MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'TRAINING_FREQUENCY'), 0),
           COALESCE(MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'EFFORT'), 0),
           COALESCE(MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'TECHNICAL_PROGRESS'), 0),
           COALESCE(MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'COMPETITION_INTEREST'), 0)
    INTO v_answer_count, v_experience, v_frequency, v_effort, v_technical, v_competition
    FROM questionnaire_answer qa
    JOIN question q ON q.question_id = qa.question_id
    JOIN question_option qo ON qo.option_id = qa.option_id
    WHERE qa.questionnaire_id = p_questionnaire_id
      AND q.dimension_code IN ('EXPERIENCE', 'TRAINING_FREQUENCY', 'EFFORT', 'TECHNICAL_PROGRESS', 'COMPETITION_INTEREST');

    IF v_answer_count < 5 THEN
        RAISE EXCEPTION 'INCOMPLETE_QUESTIONNAIRE: Chestionarul nu este complet';
    END IF;

    v_total := v_experience + v_frequency + v_effort + v_technical + v_competition;

    IF v_experience >= 5 AND v_frequency >= 5 AND (v_competition >= 3 OR v_technical >= 5) AND v_total >= 22 THEN
        RETURN 'ADVANCED';
    ELSIF v_experience >= 3 AND v_frequency >= 3 AND v_total >= 14 THEN
        RETURN 'INTERMEDIATE';
    ELSE
        RETURN 'BEGINNER';
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION calculate_sport_score(p_questionnaire_id INT, p_sport_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_sport sport%ROWTYPE;
    v_activity VARCHAR(80);
    v_environment VARCHAR(80);
    v_primary_goal VARCHAR(80);
    v_secondary_goal VARCHAR(80);
    v_medical VARCHAR(80);
    v_effort NUMERIC;
    v_free_time NUMERIC;
    v_social NUMERIC;
    v_technical NUMERIC;
    v_competition NUMERIC;
    v_budget NUMERIC;
    v_required_count INT;
    v_score NUMERIC := 0;
    v_goal_score NUMERIC := 0;
    v_medical_penalty NUMERIC := 0;
    v_budget_penalty NUMERIC := 0;
BEGIN
    SELECT * INTO v_sport
    FROM sport
    WHERE sport_id = p_sport_id
      AND active = TRUE;

    IF NOT FOUND THEN
        RETURN 0;
    END IF;

    SELECT COUNT(DISTINCT q.dimension_code),
           MAX(qo.option_code) FILTER (WHERE q.dimension_code = 'ACTIVITY_TYPE'),
           MAX(qo.option_code) FILTER (WHERE q.dimension_code = 'ENVIRONMENT'),
           MAX(qo.option_code) FILTER (WHERE q.dimension_code = 'PRIMARY_GOAL'),
           MAX(qo.option_code) FILTER (WHERE q.dimension_code = 'SECONDARY_GOAL'),
           MAX(qo.option_code) FILTER (WHERE q.dimension_code = 'MEDICAL_RESTRICTION'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'EFFORT'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'FREE_TIME'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'SOCIAL_PREFERENCE'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'TECHNICAL_PROGRESS'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'COMPETITION_INTEREST'),
           MAX(qo.numeric_value) FILTER (WHERE q.dimension_code = 'BUDGET')
    INTO v_required_count, v_activity, v_environment, v_primary_goal, v_secondary_goal, v_medical,
         v_effort, v_free_time, v_social, v_technical, v_competition, v_budget
    FROM questionnaire_answer qa
    JOIN question q ON q.question_id = qa.question_id
    JOIN question_option qo ON qo.option_id = qa.option_id
    WHERE qa.questionnaire_id = p_questionnaire_id
      AND q.dimension_code IN (
          'ACTIVITY_TYPE', 'ENVIRONMENT', 'PRIMARY_GOAL', 'SECONDARY_GOAL',
          'MEDICAL_RESTRICTION', 'EFFORT', 'FREE_TIME', 'SOCIAL_PREFERENCE',
          'TECHNICAL_PROGRESS', 'COMPETITION_INTEREST', 'BUDGET'
      );

    IF v_required_count < 8 OR v_activity IS NULL OR v_environment IS NULL
       OR v_primary_goal IS NULL OR v_effort IS NULL OR v_free_time IS NULL THEN
        RAISE EXCEPTION 'INCOMPLETE_QUESTIONNAIRE: Chestionarul nu este complet';
    END IF;

    IF v_activity = v_sport.activity_type THEN
        v_score := v_score + 20;
    ELSIF v_activity = 'MIXED' OR v_sport.activity_type = 'MIXED' THEN
        v_score := v_score + 12;
    END IF;

    IF v_environment = v_sport.environment_type THEN
        v_score := v_score + 15;
    ELSIF v_environment = 'BOTH' OR v_sport.environment_type = 'BOTH' THEN
        v_score := v_score + 10;
    END IF;

    v_score := v_score + GREATEST(0, 20 - ABS(v_effort - v_sport.effort_level) * 5);

    SELECT COALESCE(SUM(points), 0)
    INTO v_goal_score
    FROM (
        SELECT 18 AS points
        FROM sport_goal
        WHERE sport_id = p_sport_id AND goal_code = v_primary_goal
        UNION ALL
        SELECT 7 AS points
        FROM sport_goal
        WHERE sport_id = p_sport_id AND goal_code = v_secondary_goal
    ) goal_points;
    v_score := v_score + LEAST(25, v_goal_score);

    IF v_free_time >= v_sport.weekly_minutes_min THEN
        v_score := v_score + 10;
    ELSIF v_free_time >= v_sport.weekly_minutes_min * 0.7 THEN
        v_score := v_score + 6;
    ELSE
        v_score := v_score + 2;
    END IF;

    v_score := v_score + GREATEST(0, 10 - ABS(COALESCE(v_social, 3) - v_sport.social_level) * 2.5);
    v_score := v_score + GREATEST(0, 5 - ABS(COALESCE(v_technical, 3) - v_sport.technical_level) * 1.25);
    v_score := v_score + GREATEST(0, 5 - ABS(COALESCE(v_competition, 3) - v_sport.competition_level) * 1.25);

    SELECT COALESCE(SUM(srr.penalty_points), 0)
    INTO v_medical_penalty
    FROM medical_restriction mr
    JOIN sport_restriction_rule srr ON srr.restriction_id = mr.restriction_id
    WHERE srr.sport_id = p_sport_id
      AND mr.restriction_code = v_medical
      AND v_medical <> 'NONE';

    IF COALESCE(v_budget, 0) > 0 AND v_budget < v_sport.monthly_cost_estimate THEN
        v_budget_penalty := LEAST(15, (v_sport.monthly_cost_estimate - v_budget) / GREATEST(v_sport.monthly_cost_estimate, 1) * 15);
    END IF;

    v_score := v_score - LEAST(50, v_medical_penalty) - v_budget_penalty;

    RETURN ROUND(LEAST(100, GREATEST(0, v_score)), 2);
END;
$$;

CREATE OR REPLACE FUNCTION generate_sport_recommendations(p_questionnaire_id INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_level VARCHAR(20);
    v_exists BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT 1 FROM questionnaire
        WHERE questionnaire_id = p_questionnaire_id
          AND status = 'COMPLETED'
    ) INTO v_exists;

    IF NOT v_exists THEN
        RAISE EXCEPTION 'INCOMPLETE_QUESTIONNAIRE: Chestionarul nu este complet';
    END IF;

    v_level := determine_user_level(p_questionnaire_id);

    UPDATE questionnaire
    SET calculated_level = v_level
    WHERE questionnaire_id = p_questionnaire_id;

    DELETE FROM sport_recommendation
    WHERE questionnaire_id = p_questionnaire_id;

    INSERT INTO sport_recommendation (
        questionnaire_id, sport_id, compatibility_score, rank_position, explanation
    )
    SELECT p_questionnaire_id,
           ranked.sport_id,
           ranked.score,
           ranked.rank_position,
           'Scor ' || ranked.score || '/100 pentru nivel ' || v_level ||
           '. Potrivire buna pe obiective, efort, timp disponibil si preferinte; pozitia ' ||
           ranked.rank_position || ' in topul calculat automat.' AS explanation
    FROM (
        SELECT s.sport_id,
               calculate_sport_score(p_questionnaire_id, s.sport_id) AS score,
               ROW_NUMBER() OVER (
                   ORDER BY calculate_sport_score(p_questionnaire_id, s.sport_id) DESC, s.name
               ) AS rank_position
        FROM sport s
        WHERE s.active = TRUE
    ) ranked
    WHERE ranked.rank_position <= 5
      AND ranked.score > 0
    ORDER BY ranked.rank_position;
END;
$$;
