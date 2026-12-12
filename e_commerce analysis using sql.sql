CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    price DECIMAL(10,2),
    order_date DATE,
    city VARCHAR(30)
);

INSERT INTO orders VALUES
(101,'Anjali','Laptop','Electronics',1,50000,'2026-01-10','Bangalore'),
(102,'Ravi','Mobile','Electronics',2,20000,'2026-01-12','Hyderabad'),
(103,'Priya','Shoes','Fashion',1,3000,'2026-01-15','Chennai'),
(104,'Kiran','Watch','Accessories',2,5000,'2026-01-18','Bangalore'),
(105,'Sneha','Tablet','Electronics',1,25000,'2026-01-20','Mumbai'),
(106,'Arun','Shirt','Fashion',3,1500,'2026-01-22','Chennai'),
(107,'Divya','Laptop','Electronics',1,55000,'2026-01-25','Bangalore'),
(108,'Rahul','Shoes','Fashion',2,3500,'2026-01-28','Hyderabad');

SELECT * FROM orders;
SELECT * FROM orders;
SELECT COUNT(*) AS total_orders
FROM orders;
DESCRIBE orders;
SELECT * FROM orders
WHERE price > 20000;

SELECT *
FROM orders
WHERE price < 5000;

SELECT *
FROM orders
WHERE category = 'Electronics'
AND price > 20000;

SELECT customer_name, product_name, price
FROM orders;

SELECT product_name, category, price
FROM orders
ORDER BY price DESC;

SELECT
    SUM(quantity * price) AS total_revenue
FROM orders;

SELECT COUNT(order_id) AS total_orders
FROM orders;

SELECT
    AVG(quantity * price) AS average_order_value
FROM orders;

SELECT
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price
FROM orders;

SELECT
    category,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY category;

SELECT
    category,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY category;

SELECT
    city,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY city
ORDER BY total_revenue DESC;

SELECT
    category,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY category
HAVING SUM(quantity * price) > 15000;

SELECT
    customer_name,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY customer_name
ORDER BY total_revenue DESC;

SELECT
    customer_name,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 3;

SELECT
    order_date,
    SUM(quantity * price) AS daily_revenue
FROM orders
GROUP BY order_date
ORDER BY order_date;

SELECT
    MONTH(order_date) AS order_month,
    SUM(quantity * price) AS monthly_revenue
FROM orders
GROUP BY MONTH(order_date);

SELECT
    product_name,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY product_name
ORDER BY total_revenue DESC;

SELECT
    product_name,
    SUM(quantity * price) AS total_revenue
FROM orders
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 1;

SELECT
    order_date,
    product_name,
    quantity,
    price,
    (quantity * price) AS revenue
FROM orders
WHERE order_date BETWEEN '2026-01-15' AND '2026-01-25'
ORDER BY order_date;

SELECT
    SUM(quantity * price) AS total_revenue
FROM orders
WHERE order_date BETWEEN '2026-01-15' AND '2026-01-25';

SELECT
    COUNT(*) AS total_orders,
    SUM(quantity * price) AS total_revenue,
    AVG(quantity * price) AS average_order_value
FROM orders;
