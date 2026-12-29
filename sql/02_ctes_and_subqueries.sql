WITH customer_spend AS (
    SELECT
        c.customer_id,
        c.full_name,
        SUM(o.quantity * p.unit_price) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.customer_id, c.full_name
)
SELECT customer_id, full_name, total_spend
FROM customer_spend
WHERE total_spend > (SELECT AVG(total_spend) FROM customer_spend)
ORDER BY total_spend DESC;

SELECT
    o.order_id,
    o.product_id,
    o.quantity
FROM orders o
WHERE o.quantity > (
    SELECT AVG(o2.quantity)
    FROM orders o2
    WHERE o2.product_id = o.product_id
);

SELECT c.customer_id, c.full_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    WHERE o.customer_id = c.customer_id
      AND p.category = 'Electronics'
);
