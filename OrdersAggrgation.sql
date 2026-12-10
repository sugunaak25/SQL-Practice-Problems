-- 1. Table Creation
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2)
);

-- 2. Data Insertion
INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(501, 101, '2026-01-10', 250.00),
(502, 102, '2026-01-11', 600.00),
(503, 101, '2026-01-12', 300.00),
(504, 103, '2026-01-14', 150.00),
(505, 102, '2026-01-15', 100.00);

-- 3. Solution Query
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 500
ORDER BY total_spent DESC;
