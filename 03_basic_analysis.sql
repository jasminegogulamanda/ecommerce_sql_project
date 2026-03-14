-- Question 1: Total Revenue----
SELECT SUM(total_amount) AS total_revenue
FROM orders;
-- Question 2: Total Orders-----
SELECT COUNT(*) AS total_orders
FROM orders;
-- QUESTION 3:Find average order amount-----
SELECT AVG(total_amount) AS avg_order_amount
FROM orders;
-- QUESTION 3:Find the highest order amount placed----
SELECT MAX(total_amount) AS highest_order_amount
FROM orders;
-- QUESTION 4:Find the lowest order amount placed----
SELECT MIN(total_amount) AS lowest_order_amount
FROM orders;
-- Q5:Find total revenue per customer.---------
select customer_id,sum(total_amount) as total_revenue 
from orders
group by customer_id;
-- Q6:Find number of orders per customer.---------
select customer_id,count(*) as number_of_orders 
from orders
group by customer_id;
