-- ==========================================
-- Customers whose order amount is above average
-- ==========================================

SELECT c.name,
       o.total_amount
FROM customers c
JOIN orders o
    ON o.customer_id = c.customer_id
WHERE o.total_amount > (
        SELECT AVG(total_amount)
        FROM orders);
-- ==========================================
-- Customers whose total spending is above average
-- ==========================================

SELECT c.name,
       SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) >
       (
           SELECT AVG(customer_total)
           FROM (
                   SELECT SUM(total_amount) AS customer_total
                   FROM orders
                   GROUP BY customer_id
                ) AS avg_table
       );
-- Orders above average amount
SELECT order_id,
       total_amount
FROM orders
WHERE total_amount >
      (SELECT AVG(total_amount) FROM orders);
-- Find customers who placed orders.------
SELECT name
FROM customers
WHERE customer_id IN
      (SELECT customer_id FROM orders);
-- Find customers who never placed any orders.------
SELECT name
FROM customers
WHERE customer_id NOT IN
      (SELECT customer_id FROM orders);
-- finds customers without orders.-----------
SELECT c.name
FROM customers c
LEFT JOIN orders o
     ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
-- Second highest order amount
SELECT MAX(total_amount) AS second_highest
FROM orders
WHERE total_amount <
      (SELECT MAX(total_amount) FROM orders);
-- Products that were never ordered
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi
     ON oi.product_id = p.product_id
WHERE oi.order_id IS NULL;


