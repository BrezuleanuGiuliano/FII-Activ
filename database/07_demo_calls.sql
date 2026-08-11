

DROP TABLE IF EXISTS demo_runtime_result;
CREATE TEMP TABLE demo_runtime_result (
    demo_user_id INT,
    demo_questionnaire_id INT,
    demo_sport_id INT,
    demo_package_id INT,
    demo_order_id INT
);

INSERT INTO demo_runtime_result (demo_user_id, demo_questionnaire_id)
SELECT u.user_id, q.questionnaire_id
FROM app_user u
JOIN questionnaire q ON q.user_id = u.user_id
WHERE u.email = 'ana.popescu@example.com'
ORDER BY q.questionnaire_id
LIMIT 1;

SELECT generate_sport_recommendations(demo_questionnaire_id)
FROM demo_runtime_result;

SELECT
    sr.rank_position,
    s.name AS sport,
    sr.compatibility_score,
    sr.explanation
FROM demo_runtime_result d
JOIN sport_recommendation sr ON sr.questionnaire_id = d.demo_questionnaire_id
JOIN sport s ON s.sport_id = sr.sport_id
ORDER BY sr.rank_position;

UPDATE demo_runtime_result d
SET demo_sport_id = best.sport_id
FROM (
    SELECT sr.sport_id
    FROM demo_runtime_result d2
    JOIN sport_recommendation sr ON sr.questionnaire_id = d2.demo_questionnaire_id
    ORDER BY sr.rank_position
    LIMIT 1
) best;

UPDATE demo_runtime_result
SET demo_package_id = generate_equipment_package(demo_user_id, demo_questionnaire_id, demo_sport_id);

SELECT
    ep.package_id,
    au.full_name,
    s.name AS sport,
    ep.user_level,
    ep.total_price,
    ep.budget_fit_score
FROM demo_runtime_result d
JOIN equipment_package ep ON ep.package_id = d.demo_package_id
JOIN app_user au ON au.user_id = ep.user_id
JOIN sport s ON s.sport_id = ep.sport_id;

SELECT
    p.name AS product,
    pc.name AS category,
    pi.quantity,
    pi.unit_price,
    pi.mandatory
FROM demo_runtime_result d
JOIN package_item pi ON pi.package_id = d.demo_package_id
JOIN product p ON p.product_id = pi.product_id
JOIN product_category pc ON pc.category_id = p.category_id
ORDER BY pi.mandatory DESC, pc.name, p.name;

UPDATE demo_runtime_result
SET demo_order_id = place_order_from_package(demo_user_id, demo_package_id);

SELECT
    co.order_id,
    au.full_name,
    co.status,
    co.total_amount,
    co.created_at
FROM demo_runtime_result d
JOIN customer_order co ON co.order_id = d.demo_order_id
JOIN app_user au ON au.user_id = co.user_id;

SELECT
    p.name AS product,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM demo_runtime_result d
JOIN order_item oi ON oi.order_id = d.demo_order_id
JOIN product p ON p.product_id = oi.product_id
ORDER BY p.name;

-- Demonstrare trigger stoc: scadem un produs sub minim si afisam alerta.
UPDATE inventory i
SET quantity = 1
FROM product p
WHERE p.product_id = i.product_id
  AND p.name = 'Sticla sport 750ml';

SELECT
    p.name AS product,
    sa.quantity,
    sa.min_quantity,
    sa.alert_message,
    sa.created_at
FROM stock_alert sa
JOIN product p ON p.product_id = sa.product_id
WHERE p.name = 'Sticla sport 750ml'
ORDER BY sa.created_at DESC;

-- Demonstrare trigger audit pret.
UPDATE product
SET price = price + 10
WHERE name = 'Saltea yoga Eco';

SELECT
    p.name AS product,
    ppa.old_price,
    ppa.new_price,
    ppa.changed_at,
    ppa.changed_by
FROM product_price_audit ppa
JOIN product p ON p.product_id = ppa.product_id
WHERE p.name = 'Saltea yoga Eco'
ORDER BY ppa.changed_at DESC;

-- Exemplu comentat pentru exceptia de stoc insuficient:
-- UPDATE inventory
-- SET quantity = 0
-- WHERE product_id IN (
--     SELECT product_id FROM package_item
--     WHERE package_id = (SELECT demo_package_id FROM demo_runtime_result)
-- );
-- SELECT place_order_from_package(
--     (SELECT demo_user_id FROM demo_runtime_result),
--     (SELECT demo_package_id FROM demo_runtime_result)
-- );
