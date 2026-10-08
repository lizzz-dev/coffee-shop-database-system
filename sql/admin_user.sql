
/* =========================================================
   ADMIN USER SCRIPT
   Coffee Shop Application Data
   ========================================================= */


/* =====================================
   1. CREATE COFFEE SHOP TABLES
   ===================================== */

-- Menu table
CREATE TABLE menu (
    item_id NUMBER PRIMARY KEY,
    item_name VARCHAR2(50),
    price NUMBER
);

-- Orders table
CREATE TABLE orders (
    order_id NUMBER PRIMARY KEY,
    item_name VARCHAR2(50),
    quantity NUMBER,
    order_date DATE
);


/* =====================================
   AUDIT TABLE (CUSTOM AUDIT)
   ===================================== */

CREATE TABLE audit_log (
    audit_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    action_by  VARCHAR2(50),
    action_type VARCHAR2(20),
    table_name VARCHAR2(30),
    action_time DATE,
    details    VARCHAR2(200)
);

-- CREATE FUNCTION 
/* =====================================
   FUNCTION: Calculate Total Bill Amount
   ===================================== */

CREATE OR REPLACE FUNCTION calculate_total_amount (
    p_price    NUMBER,
    p_quantity NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN p_price * p_quantity;
END;
/


/* =====================================
   2. INSERT SAMPLE DATA
   ===================================== */

INSERT INTO menu VALUES (1, 'Coffee', 250);
INSERT INTO menu VALUES (2, 'Cappuccino', 350);
INSERT INTO menu VALUES (3, 'Latte', 300);

INSERT INTO orders VALUES (101, 'Coffee', 2, SYSDATE);
INSERT INTO orders VALUES (102, 'Cappuccino', 1, SYSDATE);

COMMIT;

/* =====================================
   VIEW MENU DATA
   ===================================== */
SELECT * FROM menu;


/* =====================================
   VIEW ALL ORDERS
   ===================================== */
SELECT * FROM orders;


/* =====================================
   VIEW ORDERS IN SORTED ORDER
   (Ordered Search Example)
   ===================================== */
SELECT *
FROM orders
ORDER BY order_id;


/* =====================================
   VIEW SELECTED COLUMNS ONLY
   ===================================== */
SELECT order_id, item_name, quantity
FROM orders;


/* =====================================
   COUNT TOTAL ORDERS
   ===================================== */
SELECT COUNT(*) AS total_orders
FROM orders;


/* =====================================
   3. SIMPLE TRIGGER
   ===================================== */

CREATE OR REPLACE TRIGGER trg_order_insert
AFTER INSERT ON orders
BEGIN
    DBMS_OUTPUT.PUT_LINE('New order inserted');
END;
/
 
 
/* =====================================
   AUDIT TRIGGER FOR ORDERS
   ===================================== */
CREATE OR REPLACE TRIGGER trg_audit_orders
AFTER INSERT OR UPDATE OR DELETE ON orders
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO audit_log (action_by, action_type, table_name, action_time, details)
        VALUES (USER, 'INSERT', 'ORDERS', SYSDATE,
                'Order added: ID=' || :NEW.order_id || ', Item=' || :NEW.item_name);

    ELSIF UPDATING THEN
        INSERT INTO audit_log (action_by, action_type, table_name, action_time, details)
        VALUES (USER, 'UPDATE', 'ORDERS', SYSDATE,
                'Order updated: ID=' || :NEW.order_id);

    ELSIF DELETING THEN
        INSERT INTO audit_log (action_by, action_type, table_name, action_time, details)
        VALUES (USER, 'DELETE', 'ORDERS', SYSDATE,
                'Order deleted: ID=' || :OLD.order_id);
    END IF;
END;
/

/* =====================================
   4. GRANT OBJECT PRIVILEGES
   ===================================== */

-- Cashier can insert new orders
GRANT INSERT ON orders TO cashier_role;

-- Manager can view orders
GRANT SELECT ON orders TO manager_role;

-- Inventory staff can view menu
GRANT SELECT ON menu TO inventory_role;

--Manager can check who did what
GRANT SELECT ON audit_log TO manager_role;

/* =====================================
   5. REVOKE (OPTIONAL – COMMENTED)
   ===================================== */

-- Example of REVOKE command
-- Commented for safety

-- REVOKE INSERT ON orders FROM cashier_role;

/* =====================================
   6. TRIGGER TEST 
   ===================================== */

  SET SERVEROUTPUT ON;
  INSERT INTO orders VALUES (103, 'Latte', 1, SYSDATE);
  COMMIT;

--Quick audit test (admin_user)

   INSERT INTO orders VALUES (104, 'Coffee', 1, SYSDATE);
   UPDATE orders SET quantity = 3 WHERE order_id = 104;
   DELETE FROM orders WHERE order_id = 104;
   COMMIT;

  SELECT * FROM audit_log ORDER BY audit_id;


-- TEST QUERY (PASTE THIS)
SELECT calculate_total_amount(250, 2) AS total_bill
FROM dual;

/* =====================================
   END OF ADMIN USER SCRIPT
   ===================================== */

