-- TXON Task 02
-- Queries for the e-commerce tables.
-- I ran these in SQLite after schema.sql.

-- Customers in the West region
SELECT customer_id, customer_name, city, signup_date
FROM customers
WHERE region = 'West'
ORDER BY customer_name
LIMIT 10;

-- Products priced at 1000 or more
SELECT product_name, category, unit_price
FROM products
WHERE unit_price >= 1000
ORDER BY unit_price DESC
LIMIT 8;

-- Latest delivered orders
SELECT order_id, customer_id, order_date, status
FROM orders
WHERE status = 'Delivered'
ORDER BY order_date DESC
LIMIT 10;

-- How many orders in each status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- Category revenue above 50000, cancelled orders left out
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 2) AS revenue,
       ROUND(AVG(oi.quantity), 2) AS avg_quantity
FROM order_items oi
INNER JOIN products p ON p.product_id = oi.product_id
INNER JOIN orders o ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.category
HAVING SUM(oi.quantity * oi.unit_price * (1 - oi.discount)) > 50000
ORDER BY revenue DESC;

-- Top buyers using an inner join
SELECT c.customer_name,
       c.region,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 2) AS total_spent
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.customer_name, c.region
ORDER BY total_spent DESC
LIMIT 8;

-- Customers who never placed an order (left join)
SELECT c.customer_name, c.city, c.region
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_name;

-- Monthly revenue for delivered and shipped orders
SELECT SUBSTR(o.order_date, 1, 7) AS month,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 2) AS revenue,
       COUNT(DISTINCT o.order_id) AS orders
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status IN ('Delivered', 'Shipped')
GROUP BY month
ORDER BY month;
