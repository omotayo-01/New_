-- ================================================
-- OPTIMIZED SQL QUERIES AGAINST SAMPLE DATASET
-- ================================================


-- QUERY 1: Filtered Lookup with Index
-- Fetches completed orders efficiently using index on status

SELECT id, customer_id, amount
FROM orders
WHERE status = 'completed'
LIMIT 10;


-- QUERY 2: Revenue Per Country
-- Joins customers and orders, groups by country, ranks by revenue

SELECT c.country, COUNT(o.id) AS total_orders, SUM(o.amount) AS revenue
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE o.status = 'completed'
GROUP BY c.country
ORDER BY revenue DESC;


-- QUERY 3: Fast Pagination (Keyset - no OFFSET)
-- Fetches next 20 orders after a given ID for fast page navigation

SELECT id, customer_id, amount, status
FROM orders
WHERE id > 100
ORDER BY id
LIMIT 20;


-- QUERY 4: Top 5 Customers by Spending (CTE)
-- Pre-aggregates spend per customer then joins names

WITH customer_spend AS (
    SELECT customer_id, SUM(amount) AS total_spent
    FROM orders
    WHERE status = 'completed'
    GROUP BY customer_id
)
SELECT c.name, c.email, cs.total_spent
FROM customer_spend cs
JOIN customers c ON c.id = cs.customer_id
ORDER BY cs.total_spent DESC
LIMIT 5;


-- QUERY 5: Customer Lifetime Value by Country
-- Shows all customers in a country ranked by total completed spend

SELECT
    c.id,
    c.name,
    COUNT(o.id) AS order_count,
    COALESCE(SUM(o.amount), 0) AS lifetime_value
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id AND o.status = 'completed'
WHERE c.country = 'NG'
GROUP BY c.id, c.name
ORDER BY lifetime_value DESC;