-- ==========================================
-- QUESTION 1:Show customer name and their total revenue
-- ==========================================
SELECT c.name,
       SUM(o.total_amount) AS total_revenue
FROM orders o
JOIN customers c
     ON o.customer_id = c.customer_id
GROUP BY c.name;
-- ==========================================
-- QUESTION 2:Show customer name, order_date, and total_amount
-- ==========================================
SELECT c.name,
       o.order_date,
       o.total_amount
FROM customers c
INNER JOIN orders o
    ON o.customer_id = c.customer_id;
-- ==========================================
-- QUESTION 3:Show product name and quantity sold
-- ===========================================
SELECT p.product_name,
       oi.quantity
FROM products p
INNER JOIN order_items oi
    ON oi.product_id = p.product_id;
-- ==========================================
-- QUESTION 4:Show product name and total quantity sold
-- ==========================================
SELECT p.product_id,
       p.product_name,
       SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name;
-- ==========================================
-- QUESTION 5:Which product generated the highest revenue
-- ==========================================
SELECT p.product_name,
       SUM(oi.quantity * oi.price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 1;
-- ==========================================
-- Which product generated the highest revenue
-- ==========================================
SELECT p.product_id,
       p.product_name,
       SUM(oi.price * oi.quantity) AS highest_revenue
FROM products p
JOIN order_items oi
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY highest_revenue DESC
LIMIT 1;
-- ==========================================
-- Total number of orders placed by each customer
-- ==========================================

SELECT c.customer_id,
       c.name,
       COUNT(o.order_id) AS no_of_orders
FROM customers c
JOIN orders o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;
-- ==========================================
-- Average order amount per customer
-- ==========================================
SELECT c.customer_id,
       c.name,
       AVG(o.total_amount) AS avg_order_amount
FROM customers c
JOIN orders o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name;

