-- Views pentru rapoarte admin.

CREATE OR REPLACE VIEW v_top_recommended_sports AS
SELECT
    s.sport_id,
    s.name AS sport_name,
    COUNT(sr.recommendation_id) AS recommendation_count,
    ROUND(AVG(sr.compatibility_score), 2) AS average_score
FROM sport s
JOIN sport_recommendation sr ON sr.sport_id = s.sport_id
GROUP BY s.sport_id, s.name
ORDER BY recommendation_count DESC, average_score DESC;

CREATE OR REPLACE VIEW v_revenue_by_sport AS
SELECT
    s.sport_id,
    s.name AS sport_name,
    COALESCE(ROUND(SUM(co.total_amount), 2), 0) AS total_revenue,
    COUNT(DISTINCT co.order_id) AS order_count
FROM sport s
LEFT JOIN equipment_package ep ON ep.sport_id = s.sport_id
LEFT JOIN customer_order co ON co.package_id = ep.package_id AND co.status IN ('CREATED', 'PAID')
GROUP BY s.sport_id, s.name
ORDER BY total_revenue DESC, order_count DESC;

CREATE OR REPLACE VIEW v_user_level_distribution AS
SELECT
    COALESCE(calculated_level, 'NOT_CALCULATED') AS calculated_level,
    COUNT(*) AS questionnaire_count,
    COUNT(DISTINCT user_id) AS user_count
FROM questionnaire
WHERE status = 'COMPLETED'
GROUP BY COALESCE(calculated_level, 'NOT_CALCULATED')
ORDER BY calculated_level;

CREATE OR REPLACE VIEW v_low_stock_products AS
SELECT
    p.product_id,
    p.name AS product_name,
    pc.name AS category_name,
    i.quantity,
    i.min_quantity,
    i.updated_at
FROM inventory i
JOIN product p ON p.product_id = i.product_id
JOIN product_category pc ON pc.category_id = p.category_id
WHERE i.quantity < i.min_quantity
ORDER BY (i.min_quantity - i.quantity) DESC, p.name;

CREATE OR REPLACE VIEW v_budget_vs_order_value AS
SELECT
    ROUND(AVG(q.estimated_budget), 2) AS average_declared_budget,
    ROUND(AVG(co.total_amount), 2) AS average_order_value,
    ROUND(AVG(co.total_amount) - AVG(q.estimated_budget), 2) AS average_difference,
    COUNT(DISTINCT q.questionnaire_id) AS questionnaire_count,
    COUNT(DISTINCT co.order_id) AS order_count
FROM questionnaire q
LEFT JOIN equipment_package ep ON ep.questionnaire_id = q.questionnaire_id
LEFT JOIN customer_order co ON co.package_id = ep.package_id AND co.status IN ('CREATED', 'PAID')
WHERE q.status = 'COMPLETED';

CREATE OR REPLACE VIEW v_recommendation_to_order_conversion AS
SELECT
    s.sport_id,
    s.name AS sport_name,
    COUNT(DISTINCT sr.recommendation_id) AS recommendation_count,
    COUNT(DISTINCT ep.package_id) AS generated_package_count,
    COUNT(DISTINCT co.order_id) AS order_count,
    CASE
        WHEN COUNT(DISTINCT sr.recommendation_id) = 0 THEN 0
        ELSE ROUND(COUNT(DISTINCT co.order_id)::NUMERIC / COUNT(DISTINCT sr.recommendation_id) * 100, 2)
    END AS conversion_percent
FROM sport s
LEFT JOIN sport_recommendation sr ON sr.sport_id = s.sport_id
LEFT JOIN equipment_package ep
    ON ep.sport_id = s.sport_id
   AND ep.questionnaire_id = sr.questionnaire_id
LEFT JOIN customer_order co
    ON co.package_id = ep.package_id
   AND co.status IN ('CREATED', 'PAID')
GROUP BY s.sport_id, s.name
ORDER BY conversion_percent DESC, order_count DESC, sport_name;
