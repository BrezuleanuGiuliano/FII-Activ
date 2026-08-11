-- Functii PL/pgSQL pentru generarea pachetelor si plasarea comenzilor.

CREATE OR REPLACE FUNCTION generate_equipment_package(
    p_user_id INT,
    p_questionnaire_id INT,
    p_sport_id INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_user_level VARCHAR(20);
    v_budget NUMERIC(10,2);
    v_package_id INT;
    v_total NUMERIC(10,2) := 0;
    v_remaining NUMERIC(10,2);
    v_budget_fit NUMERIC(6,2);
    v_rule RECORD;
    v_product_id INT;
    v_product_price NUMERIC(10,2);
    v_mandatory_count INT := 0;
BEGIN
    SELECT estimated_budget
    INTO v_budget
    FROM questionnaire
    WHERE questionnaire_id = p_questionnaire_id
      AND user_id = p_user_id
      AND status = 'COMPLETED';

    IF v_budget IS NULL THEN
        RAISE EXCEPTION 'INCOMPLETE_QUESTIONNAIRE: Chestionarul nu este complet';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM sport WHERE sport_id = p_sport_id AND active = TRUE) THEN
        RAISE EXCEPTION 'Sport inexistent sau inactiv';
    END IF;

    v_user_level := determine_user_level(p_questionnaire_id);
    v_remaining := v_budget;

    INSERT INTO equipment_package (user_id, questionnaire_id, sport_id, user_level, total_price, budget_fit_score)
    VALUES (p_user_id, p_questionnaire_id, p_sport_id, v_user_level, 0, 0)
    RETURNING package_id INTO v_package_id;

    FOR v_rule IN
        SELECT ser.*
        FROM sport_equipment_rule ser
        WHERE ser.sport_id = p_sport_id
          AND ser.level_target IN ('ANY', v_user_level)
        ORDER BY ser.mandatory DESC, ser.priority ASC, ser.max_budget_percent DESC
    LOOP
        v_product_id := NULL;
        v_product_price := NULL;

        SELECT p.product_id, p.price
        INTO v_product_id, v_product_price
        FROM product p
        JOIN inventory i ON i.product_id = p.product_id
        WHERE p.category_id = v_rule.category_id
          AND p.active = TRUE
          AND p.level_target IN ('ANY', v_user_level)
          AND i.quantity >= v_rule.quantity
          AND (
              (v_rule.mandatory = TRUE AND p.price * v_rule.quantity <= GREATEST(v_budget, v_budget * v_rule.max_budget_percent / 100))
              OR
              (v_rule.mandatory = FALSE AND p.price * v_rule.quantity <= LEAST(v_remaining, v_budget * v_rule.max_budget_percent / 100))
          )
        ORDER BY
          CASE WHEN p.level_target = v_user_level THEN 0 ELSE 1 END,
          CASE WHEN p.price * v_rule.quantity <= v_budget * v_rule.max_budget_percent / 100 THEN 0 ELSE 1 END,
          p.price ASC
        LIMIT 1;

        IF v_product_id IS NULL THEN
            IF v_rule.mandatory THEN
                DELETE FROM equipment_package WHERE package_id = v_package_id;
                RAISE EXCEPTION 'MANDATORY_EQUIPMENT_NOT_FOUND: Nu exista produs obligatoriu disponibil pentru sportul selectat';
            END IF;
            CONTINUE;
        END IF;

        IF NOT v_rule.mandatory AND (v_product_price * v_rule.quantity) > v_remaining THEN
            CONTINUE;
        END IF;

        INSERT INTO package_item (package_id, product_id, quantity, unit_price, mandatory)
        VALUES (v_package_id, v_product_id, v_rule.quantity, v_product_price, v_rule.mandatory)
        ON CONFLICT (package_id, product_id) DO NOTHING;

        IF FOUND THEN
            v_total := v_total + (v_product_price * v_rule.quantity);
            v_remaining := v_budget - v_total;
            IF v_rule.mandatory THEN
                v_mandatory_count := v_mandatory_count + 1;
            END IF;
        END IF;
    END LOOP;

    IF v_mandatory_count = 0 THEN
        DELETE FROM equipment_package WHERE package_id = v_package_id;
        RAISE EXCEPTION 'MANDATORY_EQUIPMENT_NOT_FOUND: Nu s-a putut genera niciun produs obligatoriu';
    END IF;

    IF v_budget <= 0 THEN
        v_budget_fit := 0;
    ELSIF v_total <= v_budget THEN
        v_budget_fit := ROUND(GREATEST(0, 100 - ((v_budget - v_total) / v_budget * 20)), 2);
    ELSE
        v_budget_fit := ROUND(GREATEST(0, 100 - ((v_total - v_budget) / v_budget * 50)), 2);
    END IF;

    UPDATE equipment_package
    SET total_price = ROUND(v_total, 2),
        budget_fit_score = v_budget_fit
    WHERE package_id = v_package_id;

    RETURN v_package_id;
END;
$$;

CREATE OR REPLACE FUNCTION place_order_from_package(
    p_user_id INT,
    p_package_id INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_id INT;
    v_total NUMERIC(10,2);
    v_bad_product VARCHAR(180);
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM equipment_package
        WHERE package_id = p_package_id
          AND user_id = p_user_id
    ) THEN
        RAISE EXCEPTION 'PACKAGE_NOT_FOUND_OR_FORBIDDEN: Pachet inexistent sau nu apartine utilizatorului';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM package_item WHERE package_id = p_package_id) THEN
        RAISE EXCEPTION 'PACKAGE_NOT_FOUND_OR_FORBIDDEN: Pachet inexistent sau nu apartine utilizatorului';
    END IF;

    PERFORM 1
    FROM inventory i
    JOIN package_item pi ON pi.product_id = i.product_id
    WHERE pi.package_id = p_package_id
    FOR UPDATE OF i;

    SELECT p.name
    INTO v_bad_product
    FROM package_item pi
    JOIN product p ON p.product_id = pi.product_id
    JOIN inventory i ON i.product_id = pi.product_id
    WHERE pi.package_id = p_package_id
      AND i.quantity < pi.quantity
    ORDER BY p.name
    LIMIT 1;

    IF v_bad_product IS NOT NULL THEN
        RAISE EXCEPTION 'INSUFFICIENT_STOCK: Stoc insuficient pentru produsul %', v_bad_product;
    END IF;

    SELECT ROUND(SUM(quantity * unit_price), 2)
    INTO v_total
    FROM package_item
    WHERE package_id = p_package_id;

    INSERT INTO customer_order (user_id, package_id, status, total_amount)
    VALUES (p_user_id, p_package_id, 'CREATED', v_total)
    RETURNING order_id INTO v_order_id;

    INSERT INTO order_item (order_id, product_id, quantity, unit_price)
    SELECT v_order_id, product_id, quantity, unit_price
    FROM package_item
    WHERE package_id = p_package_id;

    UPDATE inventory i
    SET quantity = i.quantity - pi.quantity
    FROM package_item pi
    WHERE pi.package_id = p_package_id
      AND pi.product_id = i.product_id;

    RETURN v_order_id;
END;
$$;

CREATE OR REPLACE FUNCTION place_order_from_items(
    p_user_id INT,
    p_items JSONB
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_id INT;
    v_total NUMERIC(10,2);
    v_bad_product VARCHAR(180);
BEGIN
    IF p_items IS NULL OR jsonb_typeof(p_items) <> 'array' OR jsonb_array_length(p_items) = 0 THEN
        RAISE EXCEPTION 'EMPTY_ORDER: Cosul este gol';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        WHERE item."productId" IS NULL
           OR item.quantity IS NULL
           OR item.quantity <= 0
    ) THEN
        RAISE EXCEPTION 'INVALID_ORDER_ITEM: Produsele din cos trebuie sa aiba cantitate pozitiva';
    END IF;

    WITH requested_items AS (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    )
    SELECT COALESCE(p.name, 'produs necunoscut')
    INTO v_bad_product
    FROM requested_items ri
    LEFT JOIN product p ON p.product_id = ri.product_id
    WHERE p.product_id IS NULL OR p.active = FALSE
    ORDER BY COALESCE(p.name, 'produs necunoscut')
    LIMIT 1;

    IF v_bad_product IS NOT NULL THEN
        RAISE EXCEPTION 'PRODUCT_NOT_AVAILABLE: Produs indisponibil %', v_bad_product;
    END IF;

    WITH requested_items AS (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    )
    SELECT p.name
    INTO v_bad_product
    FROM requested_items ri
    JOIN product p ON p.product_id = ri.product_id
    JOIN inventory i ON i.product_id = ri.product_id
    WHERE i.quantity < ri.quantity
    ORDER BY p.name
    LIMIT 1;

    IF v_bad_product IS NOT NULL THEN
        RAISE EXCEPTION 'INSUFFICIENT_STOCK: Stoc insuficient pentru produsul %', v_bad_product;
    END IF;

    PERFORM 1
    FROM inventory i
    JOIN (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    ) ri ON ri.product_id = i.product_id
    FOR UPDATE OF i;

    WITH requested_items AS (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    )
    SELECT ROUND(SUM(ri.quantity * p.price), 2)
    INTO v_total
    FROM requested_items ri
    JOIN product p ON p.product_id = ri.product_id;

    INSERT INTO customer_order (user_id, package_id, status, total_amount)
    VALUES (p_user_id, NULL, 'CREATED', v_total)
    RETURNING order_id INTO v_order_id;

    WITH requested_items AS (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    )
    INSERT INTO order_item (order_id, product_id, quantity, unit_price)
    SELECT v_order_id, ri.product_id, ri.quantity, p.price
    FROM requested_items ri
    JOIN product p ON p.product_id = ri.product_id;

    UPDATE inventory i
    SET quantity = i.quantity - ri.quantity
    FROM (
        SELECT "productId" AS product_id, SUM(quantity)::INT AS quantity
        FROM jsonb_to_recordset(p_items) AS item("productId" INT, quantity INT)
        GROUP BY "productId"
    ) ri
    WHERE ri.product_id = i.product_id;

    RETURN v_order_id;
END;
$$;
