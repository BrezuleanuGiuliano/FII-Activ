-- Triggere pentru inventar, alerte de stoc si audit preturi.

CREATE OR REPLACE FUNCTION trg_inventory_set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at := NOW();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS before_inventory_update_set_updated_at ON inventory;
CREATE TRIGGER before_inventory_update_set_updated_at
BEFORE UPDATE ON inventory
FOR EACH ROW
EXECUTE FUNCTION trg_inventory_set_updated_at();

CREATE OR REPLACE FUNCTION trg_inventory_low_stock_alert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_product_name VARCHAR(180);
BEGIN
    IF NEW.quantity < NEW.min_quantity THEN
        SELECT name INTO v_product_name
        FROM product
        WHERE product_id = NEW.product_id;

        IF NOT EXISTS (
            SELECT 1
            FROM stock_alert
            WHERE product_id = NEW.product_id
              AND resolved = FALSE
        ) THEN
            INSERT INTO stock_alert (product_id, quantity, min_quantity, alert_message)
            VALUES (
                NEW.product_id,
                NEW.quantity,
                NEW.min_quantity,
                'Stoc sub minim pentru produsul ' || COALESCE(v_product_name, NEW.product_id::TEXT)
            );
        END IF;
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS after_inventory_update_low_stock_alert ON inventory;
CREATE TRIGGER after_inventory_update_low_stock_alert
AFTER UPDATE ON inventory
FOR EACH ROW
EXECUTE FUNCTION trg_inventory_low_stock_alert();

CREATE OR REPLACE FUNCTION trg_product_price_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.price IS DISTINCT FROM NEW.price THEN
        INSERT INTO product_price_audit (product_id, old_price, new_price)
        VALUES (NEW.product_id, OLD.price, NEW.price);
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS after_product_price_update_audit ON product;
CREATE TRIGGER after_product_price_update_audit
AFTER UPDATE OF price ON product
FOR EACH ROW
EXECUTE FUNCTION trg_product_price_audit();
