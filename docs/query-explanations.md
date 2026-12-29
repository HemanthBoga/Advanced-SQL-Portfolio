# Query Explanations & Expected Outputs

This document summarizes the business question, SQL technique, and expected output for each analytical query in the repository.

---

## 1. `sql/01_joins.sql`

### Query 1: Order Line Items with Customer and Product Details
- **Business Question:** What did each customer buy, when did they order it, and what was the line-item revenue?
- **SQL Technique:** Multi-table `INNER JOIN` across `orders`, `customers`, and `products` with a calculated `line_total` (`quantity * unit_price`), sorted by `order_date` and `order_id`.
- **Expected Output:** One row per order showing `order_id`, `order_date`, `customer_name`, `region`, `product_name`, `quantity`, `unit_price`, and `line_total`.

### Query 2: Customers with No Orders
- **Business Question:** Which registered customers have not placed any orders yet?
- **SQL Technique:** `LEFT JOIN` from `customers` to `orders` filtered with `WHERE o.order_id IS NULL`.
- **Expected Output:** Lists inactive customers who have zero matching orders (e.g., `Kiran Patel` in the `East` region).

### Query 3: Regional and Category Revenue Summary
- **Business Question:** Which region and product category combinations generate the highest revenue and unit volume?
- **SQL Technique:** `INNER JOIN` combined with `GROUP BY c.region, p.category`, `SUM()` aggregations, and `ORDER BY total_revenue DESC`.
- **Expected Output:** Aggregated rows per `(region, category)` showing `total_units_sold` and `total_revenue`, ranked from highest to lowest revenue.

---

## 2. `sql/02_ctes_and_subqueries.sql`

### Query 1: High-Value Customers Above Average Spend
- **Business Question:** Which customers spend more than the average customer across all orders?
- **SQL Technique:** Common Table Expression (`customer_spend`) to aggregate spend per customer, filtered against a scalar subquery (`SELECT AVG(total_spend) FROM customer_spend`).
- **Expected Output:** Customers whose `total_spend` is strictly greater than the overall customer average, sorted from highest to lowest spend.

### Query 2: Orders with Above-Average Quantity for Their Product
- **Business Question:** Which individual orders had a larger quantity than the typical order for that same product?
- **SQL Technique:** Correlated subquery in the `WHERE` clause comparing `o.quantity` against `AVG(o2.quantity)` for the matching `product_id`.
- **Expected Output:** Order rows (`order_id`, `product_name`, `quantity`, `order_date`) representing bulk or above-average purchases per product.

### Query 3: Customers Who Purchased Electronics
- **Business Question:** Which customers have purchased at least one product in the `Electronics` category?
- **SQL Technique:** `EXISTS` semi-join subquery checking `orders` joined with `products` where `p.category = 'Electronics'`.
- **Expected Output:** Distinct list of `customer_id`, `customer_name`, and `region` for customers who bought Electronics, without duplicating customers who placed multiple Electronics orders.

---

## 3. `sql/03_window_functions.sql`

### Query 1: Rank Customers per Region by Total Spend
- **Business Question:** Who are the top-spending customers within each geographic region?
- **SQL Technique:** CTE (`regional_spend`) paired with `DENSE_RANK() OVER (PARTITION BY region ORDER BY total_spend DESC)`.
- **Expected Output:** Customers grouped by `region` with their `total_spend` and `region_rank` (1 for the top spender in each region, handling ties without gaps).

### Query 2: Running Revenue Total Over Time
- **Business Question:** How does cumulative revenue grow order by order over time?
- **SQL Technique:** CTE (`order_totals`) paired with a cumulative window sum `SUM(order_revenue) OVER (ORDER BY order_date, order_id)`.
- **Expected Output:** Chronological list of orders showing each order's `order_revenue` alongside the monotonically increasing `running_revenue`.

### Query 3: Previous Order Date per Customer
- **Business Question:** How frequently do repeat customers place consecutive orders?
- **SQL Technique:** `LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date)` window function.
- **Expected Output:** Each customer's orders in chronological order with `previous_order_date` (`NULL` for a customer's first order and the prior `order_date` for subsequent orders).
