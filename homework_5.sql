USE store_db;

-- ЗАВДАННЯ 1
SELECT 
    od.*,
    (SELECT customer_id FROM orders o WHERE o.id = od.order_id) AS customer_id
FROM order_details od;

-- ЗАВДАННЯ 2
SELECT * FROM order_details 
WHERE order_id IN (
    SELECT id 
    FROM orders 
    WHERE shipper_id = 3
);

-- ЗАВДАННЯ 3
SELECT 
    order_id,
    AVG(quantity) AS avg_quantity
FROM (
    SELECT * FROM order_details 
    WHERE quantity > 10
) AS temp_table
GROUP BY order_id;

-- ЗАВДАННЯ 4
WITH temp AS (
    SELECT * FROM order_details 
    WHERE quantity > 10
)
SELECT 
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;

-- ЗАВДАННЯ 5
DROP FUNCTION IF EXISTS DivideFloats;

DELIMITER //
CREATE FUNCTION DivideFloats(num1 FLOAT, num2 FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN num1 / num2;
END //
DELIMITER ;

SELECT 
    id, 
    quantity, 
    DivideFloats(quantity, 2.0) AS result
FROM order_details;