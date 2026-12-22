
CREATE DATABASE RetailReturnsSet3DB;
GO

USE RetailReturnsSet3DB;
GO

-- TABLE CREATION

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    manager_id INT,
    store_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    store_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    return_date DATE,
    return_quantity INT,
    reason VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT,
    store_id INT,
    refund_amount DECIMAL(10,2),
    refund_date DATE,
    FOREIGN KEY (return_id) REFERENCES returns(return_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    return_id INT,
    customer_id INT,
    feedback_text VARCHAR(255),
    rating INT,
    FOREIGN KEY (return_id) REFERENCES returns(return_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

GO

-- INSERT DATA

INSERT INTO stores VALUES
(1, 'Chennai Central Store', 'North'),
(2, 'Coimbatore City Store', 'North'),
(3, 'Madurai Main Store', 'South'),
(4, 'Salem Retail Store', 'South');

INSERT INTO employees VALUES
(101, 'Ramesh', NULL, 1);

INSERT INTO employees VALUES
(102, 'Suresh', 101, 2),
(103, 'Karthik', 101, 3),
(104, 'Vijay', 102, 1),
(105, 'Nithya', 102, 4);

INSERT INTO customers VALUES
(1, 'Arun Kumar', 'Chennai'),
(2, 'Priya Sharma', 'Coimbatore'),
(3, 'Rahul Raj', 'Madurai'),
(4, 'Divya Sri', 'Salem'),
(5, 'Meena Devi', 'Chennai');

INSERT INTO products VALUES
(201, 'Laptop', 'Electronics'),
(202, 'Headphones', 'Electronics'),
(203, 'Office Chair', 'Furniture'),
(204, 'Keyboard', 'Accessories');

INSERT INTO orders VALUES
(1001, 1, 1, '2026-10-01'),
(1002, 2, 2, '2026-10-03'),
(1003, 3, 3, '2026-10-05'),
(1004, 4, 4, '2026-10-07'),
(1005, 1, 2, '2026-10-10'),
(1006, 5, 1, '2026-10-12'),
(1007, 2, 3, '2026-10-15'),
(1008, 3, 2, '2026-10-18');

INSERT INTO order_items VALUES
(1, 1001, 201, 10, 50000),
(2, 1002, 201, 10, 50000),
(3, 1003, 202, 20, 2000),
(4, 1004, 202, 20, 2000),
(5, 1005, 203, 10, 8000),
(6, 1006, 203, 10, 8000),
(7, 1007, 204, 15, 1500),
(8, 1008, 204, 15, 1500);

INSERT INTO returns VALUES
(501, 1001, 201, '2026-10-10', 3, 'Damaged product'),
(502, 1002, 201, '2026-10-12', 2, 'Defective product'),
(503, 1003, 202, '2026-10-14', 1, 'Wrong item'),
(504, 1004, 202, '2026-10-16', 0, 'No return'),
(505, 1005, 203, '2026-10-18', 2, 'Quality issue'),
(506, 1006, 203, '2026-10-20', 0, 'No return'),
(507, 1007, 204, '2026-10-22', 2, 'Damaged product'),
(508, 1008, 204, '2026-10-24', 0, 'No return');

INSERT INTO refunds VALUES
(701, 501, 1, 10000, '2026-10-11'),
(702, 502, 2, 20000, '2026-10-13'),
(703, 503, 3, 2000, '2026-10-15'),
(704, 505, 2, 16000, '2026-10-19'),
(705, 507, 1, 3000, '2026-10-23');

INSERT INTO feedback VALUES
(801, 501, 1, 'Product was damaged', 2),
(802, 502, 2, 'Replacement requested', 3),
(803, 503, 3, 'Wrong product delivered', 2),
(804, 505, 1, 'Quality was poor', 1),
(805, 507, 2, 'Received damaged item', 2);

GO

-- QUERY 1: PRODUCT-WISE RETURN RATE

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold,
    COALESCE(SUM(r.return_quantity), 0) AS total_returned,
    ROUND(
        COALESCE(SUM(r.return_quantity), 0) * 100.0 / SUM(oi.quantity), 2
    ) AS return_rate
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING ROUND(
    COALESCE(SUM(r.return_quantity), 0) * 100.0 / SUM(oi.quantity), 2
) > 10;

-- QUERY 2: CUSTOMERS WITH RETURNS BUT NO REFUNDS

SELECT
    c.customer_id,
    c.customer_name,
    r.return_id,
    r.reason
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN returns r ON o.order_id = r.order_id
WHERE r.return_quantity > 0
AND r.return_id NOT IN (
    SELECT return_id
    FROM refunds
    WHERE return_id IS NOT NULL
);

-- QUERY 3: TOTAL REFUND PER STORE

SELECT
    s.store_id,
    s.store_name,
    SUM(rf.refund_amount) AS total_refund
FROM stores s
JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC;

-- QUERY 4: EMPLOYEE AND MANAGER DETAILS

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- QUERY 5: ALL STORES AND THEIR TOTAL REFUNDS

SELECT
    s.store_name,
    s.region,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund
FROM stores s
LEFT JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.store_name, s.region;

-- QUERY 6: CUSTOMERS WHO HAVE RETURNED PRODUCTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN returns r ON o.order_id = r.order_id
    WHERE r.return_quantity > 0
);

-- QUERY 7: CUSTOMERS WHO HAVE NEVER RETURNED PRODUCTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT o.customer_id
    FROM orders o
    JOIN returns r ON o.order_id = r.order_id
    WHERE r.return_quantity > 0
    AND r.return_id IS NOT NULL
);

-- QUERY 8: CUSTOMERS WITH RETURNS BUT NO REFUNDS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    JOIN returns r ON o.order_id = r.order_id
    WHERE o.customer_id = c.customer_id
    AND r.return_quantity > 0
)
AND NOT EXISTS (
    SELECT 1
    FROM orders o
    JOIN returns r ON o.order_id = r.order_id
    JOIN refunds rf ON r.return_id = rf.return_id
    WHERE o.customer_id = c.customer_id
    AND r.return_quantity > 0
);

-- QUERY 9: STORES WITH REFUNDS GREATER THAN ANY OTHER STORE IN SAME REGION

SELECT
    s.store_name,
    s.region,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund
FROM stores s
LEFT JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING COALESCE(SUM(rf.refund_amount), 0) > ANY (
    SELECT regional_refunds
    FROM (
        SELECT
            s2.store_id,
            COALESCE(SUM(rf2.refund_amount), 0) AS regional_refunds
        FROM stores s2
        LEFT JOIN refunds rf2 ON s2.store_id = rf2.store_id
        WHERE s2.region = s.region
        AND s2.store_id <> s.store_id
        GROUP BY s2.store_id
    ) AS other_stores
);

-- QUERY 10: STORES WITH REFUNDS GREATER THAN ALL OTHER STORES IN SAME REGION

SELECT
    s.store_name,
    s.region,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund
FROM stores s
LEFT JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING COALESCE(SUM(rf.refund_amount), 0) > ALL (
    SELECT regional_refunds
    FROM (
        SELECT
            s2.store_id,
            COALESCE(SUM(rf2.refund_amount), 0) AS regional_refunds
        FROM stores s2
        LEFT JOIN refunds rf2 ON s2.store_id = rf2.store_id
        WHERE s2.region = s.region
        AND s2.store_id <> s.store_id
        GROUP BY s2.store_id
    ) AS other_stores
);

-- QUERY 11: PRODUCTS WITH ABOVE-AVERAGE RETURN QUANTITY

SELECT
    p.product_name,
    SUM(r.return_quantity) AS total_returned
FROM products p
JOIN returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(r.return_quantity) > (
    SELECT AVG(product_returns)
    FROM (
        SELECT SUM(return_quantity) AS product_returns
        FROM returns
        GROUP BY product_id
    ) AS return_totals
);

-- QUERY 12: STORES WITH THE HIGHEST TOTAL REFUND

SELECT
    s.store_name,
    SUM(rf.refund_amount) AS total_refund
FROM stores s
JOIN refunds rf ON s.store_id = rf.store_id
GROUP BY s.store_id, s.store_name
HAVING SUM(rf.refund_amount) = (
    SELECT MAX(store_total)
    FROM (
        SELECT SUM(refund_amount) AS store_total
        FROM refunds
        GROUP BY store_id
    ) AS store_refund_totals
);
