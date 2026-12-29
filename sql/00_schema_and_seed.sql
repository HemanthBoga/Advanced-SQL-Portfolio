CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Aarav Sharma', 'North', '2025-11-01'),
(2, 'Priya Nair', 'South', '2025-11-15'),
(3, 'Rohan Verma', 'West', '2025-12-03'),
(4, 'Sneha Reddy', 'South', '2026-01-10'),
(5, 'Kiran Patel', 'East', '2026-01-22');

INSERT INTO products VALUES
(101, 'Laptop Pro', 'Electronics', 1200.00),
(102, 'Monitor 27-inch', 'Electronics', 320.00),
(103, 'Ergonomic Chair', 'Furniture', 280.00),
(104, 'Standing Desk', 'Furniture', 450.00),
(105, 'Wireless Mouse', 'Accessories', 25.00);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-12'),
(1002, 2, 105, 4, '2026-01-18'),
(1003, 1, 102, 2, '2026-02-05'),
(1004, 3, 104, 1, '2026-02-14'),
(1005, 4, 101, 1, '2026-02-20'),
(1006, 2, 103, 2, '2026-03-04'),
(1007, 4, 102, 1, '2026-03-19'),
(1008, 3, 105, 3, '2026-04-02');
