-- Insert Customers -----------
INSERT INTO customers (name, email, city, registration_date) VALUES
('Jasmine R', 'jasmine@gmail.com', 'Hyderabad', '2024-01-15'),
('Ravi Kumar', 'ravi@gmail.com', 'Delhi', '2023-11-20'),
('Sneha Patel', 'sneha@gmail.com', 'Mumbai', '2024-03-10'),
('Arjun Rao', 'arjun@gmail.com', 'Hyderabad', '2023-12-05'),
('Priya Sharma', 'priya@gmail.com', 'Bangalore', '2024-02-25'),
('Kiran Das', 'kiran@gmail.com', 'Chennai', '2023-10-18'),
('Megha Singh', 'megha@gmail.com', 'Delhi', '2024-04-12'),
('Rahul Verma', 'rahul@gmail.com', 'Mumbai', '2023-09-30');
SELECT * FROM customers;
-- Insert orders ----------
USE ecommerce_project;
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-04-01', 85000),
(2, '2024-04-02', 5000),
(3, '2024-04-03', 65000),
(1, '2024-04-05', 3000),
(5, '2024-04-06', 15000),
(4, '2024-04-07', 25000),
(6, '2024-04-08', 7000),
(7, '2024-04-09', 20000);
SELECT * FROM orders;
-- Insert Order Items----------
USE ecommerce_project;

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 80000),
(1, 4, 1, 5000),
(2, 4, 1, 5000),
(3, 3, 1, 65000),
(4, 5, 1, 3000),
(5, 8, 1, 15000),
(6, 9, 1, 25000),
(7, 10, 1, 7000),
(8, 11, 1, 20000);
SELECT * FROM order_items;
-- Insert Payments------
INSERT INTO payments (order_id, payment_method, payment_date, amount) VALUES
(1, 'Credit Card', '2024-04-01', 85000),
(2, 'UPI', '2024-04-02', 5000),
(3, 'Debit Card', '2024-04-03', 65000),
(4, 'UPI', '2024-04-05', 3000),
(5, 'Credit Card', '2024-04-06', 15000),
(6, 'Net Banking', '2024-04-07', 25000),
(7, 'UPI', '2024-04-08', 7000),
(8, 'Credit Card', '2024-04-09', 20000);
SELECT * FROM payments;
-- Insert Products-------------
INSERT INTO products (product_name, category, price) VALUES
('iPhone 15', 'Electronics', 80000),
('Samsung TV', 'Electronics', 45000),
('Laptop Dell', 'Electronics', 65000),
('Nike Shoes', 'Fashion', 5000),
('Levis Jeans', 'Fashion', 3000),
('T-shirt', 'Fashion', 1200),
('Refrigerator', 'Home Appliances', 30000),
('Microwave Oven', 'Home Appliances', 15000),
('Washing Machine', 'Home Appliances', 25000),
('Office Chair', 'Furniture', 7000),
('Dining Table', 'Furniture', 20000),
('Study Table', 'Furniture', 10000);
SELECT * FROM products;





