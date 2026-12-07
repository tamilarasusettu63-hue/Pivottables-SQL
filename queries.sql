-- Q1. SELECT + WHERE: which orders are worth more than 700 INR?
SELECT order_id, product, quantity, amount
FROM orders
WHERE amount > 700;

-- Q2. GROUP BY: how many orders and how much revenue per product?
SELECT product,
       COUNT(*)    AS total_orders,
       SUM(amount) AS revenue,
       ROUND(AVG(amount), 1) AS avg_order_value
FROM orders
GROUP BY product
ORDER BY revenue DESC;

-- Q3. JOIN: show customer name and city with each order
SELECT o.order_id, c.name, c.city, o.product, o.amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id
LIMIT 8;

-- Q4. ORDER BY + LIMIT: top 3 customers by total spend
SELECT c.name, c.city, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC
LIMIT 3;

-- Q5. CTE (WITH): customers who spent more than the average customer
WITH customer_totals AS (
    SELECT c.name, c.city, SUM(o.amount) AS total_spent
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id, c.name, c.city
)
SELECT name, city, total_spent
FROM customer_totals
WHERE total_spent > (SELECT AVG(total_spent) FROM customer_totals)
ORDER BY total_spent DESC;
