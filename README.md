# Advanced SQL Portfolio

A curated collection of practical, production-style SQL queries demonstrating analytical problem-solving using **PostgreSQL / MySQL 8+** syntax.

## Topics Covered
- **Schema & Seed Data** (`00_schema_and_seed.sql`) - Normalized e-commerce schema with customers, products, and orders.
- **Joins** (`01_joins.sql`) - `INNER JOIN`, `LEFT JOIN`, and multi-table aggregations.
- **CTEs & Subqueries** (`02_ctes_and_subqueries.sql`) - Common Table Expressions, correlated subqueries, and `EXISTS` filtering.
- **Window Functions** (`03_window_functions.sql`) - `DENSE_RANK`, `LAG`, and running totals.

## Business Problems & Expected Outputs
- **`sql/01_joins.sql`**:
  - **Order line-item details**: Joins `orders`, `customers`, and `products` to produce each order's customer, product, quantity, unit price, and `line_total` ordered by `order_date`.
  - **Inactive customer detection**: Uses `LEFT JOIN` to identify customers with zero orders (e.g., `Kiran Patel` in the `East` region).
  - **Regional & category revenue**: Aggregates total units sold and revenue per region and product category, sorted from highest to lowest revenue.
- **`sql/02_ctes_and_subqueries.sql`**:
  - **High-value customers**: Uses a CTE (`customer_spend`) and scalar subquery to find customers whose total spend exceeds the average customer spend.
  - **Above-average order quantities**: Uses a correlated subquery to flag orders where `quantity` exceeds the average quantity for that specific product.
  - **Electronics buyers**: Uses `EXISTS` to list customers who have purchased at least one item in the `Electronics` category.
- **`sql/03_window_functions.sql`**:
  - **Regional customer rankings**: Uses `DENSE_RANK() OVER (PARTITION BY region ORDER BY total_spend DESC)` to rank customers within each region by total spend.
  - **Running revenue total**: Computes cumulative revenue over time using `SUM(order_revenue) OVER (ORDER BY order_date, order_id)`.
  - **Purchase cadence**: Uses `LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date)` to display each customer's previous order date alongside their current order.

For query-by-query breakdowns, see [`docs/query-explanations.md`](docs/query-explanations.md).

## Project Structure
- `sql/00_schema_and_seed.sql`
- `sql/01_joins.sql`
- `sql/02_ctes_and_subqueries.sql`
- `sql/03_window_functions.sql`
- `docs/query-explanations.md`

## How to Run
1. Run `sql/00_schema_and_seed.sql` in **MySQL 8+**, **PostgreSQL**, or **SQLite 3.25+**.
2. Execute each numbered `.sql` file in order to inspect the analytical outputs.

## License
MIT License
