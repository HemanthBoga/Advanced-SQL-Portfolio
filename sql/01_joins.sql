SELECT
    o.order_id,
    o.order_date,
    c.full_name,
    c.region,
    p.product_name,
    o.quantity,
    (o.quantity * p.unit_price) AS line_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_date;

SELECT
    c.customer_id,
    c.full_name,
    c.region
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    c.region,
    p.category,
    SUM(o.quantity) AS units_sold,
    SUM(o.quantity * p.unit_price) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.region, p.category
ORDER BY total_revenue DESC;
