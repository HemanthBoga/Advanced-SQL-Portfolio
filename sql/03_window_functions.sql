WITH regional_spend AS (
    SELECT
        c.region,
        c.full_name,
        SUM(o.quantity * p.unit_price) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.region, c.full_name
)
SELECT
    region,
    full_name,
    total_spend,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY total_spend DESC) AS regional_rank
FROM regional_spend;

WITH order_totals AS (
    SELECT
        o.order_id,
        o.order_date,
        (o.quantity * p.unit_price) AS order_revenue
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
)
SELECT
    order_id,
    order_date,
    order_revenue,
    SUM(order_revenue) OVER (ORDER BY order_date, order_id) AS running_revenue
FROM order_totals
ORDER BY order_date, order_id;

SELECT
    customer_id,
    order_id,
    order_date,
    LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS previous_order_date
FROM orders
ORDER BY customer_id, order_date;
