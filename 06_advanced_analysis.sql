-- ==========================================
-- Top 3 customers who spent the most money
SELECT c.name,
       SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC
LIMIT 3;
-- Find the product that generated the highest revenue.-----
SELECT p.product_name,
       SUM(oi.price * oi.quantity) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 1;
-- ==========================================
-- Customers who placed more than 1 order
-- ==========================================
SELECT c.name,
       COUNT(o.order_id) AS number_of_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 1;
-- ==========================================
-- Monthly revenue generated
-- ==========================================
SELECT EXTRACT(MONTH FROM order_date) AS month,
       SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY month;
-- ===========================
-- Top selling products
-- ===============================
SELECT p.product_name,
       SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi 
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;
-- ==================================
-- Which product sold the highest quantity
-- ====================================
SELECT p.product_name,
       SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi 
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 1;
-- =====================================
-- Customer who spent the most money
-- ======================================
SELECT c.name, SUM(o.total_amount) AS spent_money
FROM customers c 
JOIN orders o 
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY spent_money DESC
LIMIT 1;
-- ====================================
-- Top 3 customers who spent the most money
-- =====================================
SELECT c.name, SUM(o.total_amount) AS spent_money
FROM customers c
INNER JOIN orders o 
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY spent_money DESC
LIMIT 3;




