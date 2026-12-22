
-- =============================================
-- RETAIL SALES DATABASE
-- MICROSOFT SQL SERVER
-- =============================================

-- CREATE DATABASE

IF DB_ID('RetailSalesDB') IS NULL
BEGIN
    CREATE DATABASE RetailSalesDB;
END;
GO

USE RetailSalesDB;
GO

-- =============================================
-- 1. CREATE TABLES
-- =============================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    created_at DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    CONSTRAINT FK_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    CONSTRAINT FK_order_items_orders
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT FK_order_items_products
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    CONSTRAINT FK_payments_orders
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- =============================================
-- 2. INSERT SAMPLE DATA
-- =============================================

INSERT INTO customers VALUES
(1,'Arun','Coimbatore','2025-01-10'),
(2,'Bala','Chennai','2025-02-15'),
(3,'Kumar','Coimbatore','2025-03-20'),
(4,'Ravi','Madurai','2025-04-10'),
(5,'Priya','Chennai','2025-05-15'),
(6,'Divya','Salem','2025-06-01');

INSERT INTO products VALUES
(101,'Laptop','Electronics'),
(102,'Mobile','Electronics'),
(103,'Chair','Furniture'),
(104,'Table','Furniture'),
(105,'Headphones','Accessories'),
(106,'Keyboard','Accessories');

INSERT INTO orders VALUES
(1001,1,'2026-01-05'),
(1002,1,'2026-01-10'),
(1003,1,'2026-02-05'),
(1004,1,'2026-02-15'),
(1005,2,'2026-01-12'),
(1006,2,'2026-02-20'),
(1007,3,'2026-02-10'),
(1008,3,'2026-03-05'),
(1009,4,'2026-03-10'),
(1010,5,'2026-03-15');

INSERT INTO order_items VALUES
(1,1001,101,1,50000),
(2,1001,105,2,1000),
(3,1002,102,2,20000),
(4,1003,103,2,3000),
(5,1004,104,1,5000),
(6,1005,101,1,50000),
(7,1005,106,2,1500),
(8,1006,102,1,20000),
(9,1007,105,3,1000),
(10,1008,101,1,50000),
(11,1009,103,2,3000),
(12,1010,104,2,5000);

INSERT INTO payments VALUES
(1,1001,'2026-01-05',52000,'Paid'),
(2,1002,'2026-01-10',40000,'Paid'),
(3,1003,'2026-02-05',6000,'Paid'),
(4,1005,'2026-01-12',53000,'Paid'),
(5,1006,'2026-02-20',20000,'Paid'),
(6,1007,'2026-02-10',3000,'Paid'),
(7,1009,'2026-03-10',6000,'Paid');

-- =============================================
-- 3. TOP 5 PRODUCTS BY REVENUE
-- =============================================

SELECT TOP 5
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- =============================================
-- 4. MONTH-WISE SALES
-- =============================================

SELECT
    FORMAT(o.order_date,'yyyy-MM') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY FORMAT(o.order_date,'yyyy-MM')
ORDER BY sales_month;

-- =============================================
-- 5. CUSTOMERS WITH MORE THAN THREE ORDERS
-- =============================================

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- =============================================
-- 6. AVERAGE BASKET VALUE PER CITY
-- =============================================

SELECT
    c.city,
    ROUND(AVG(x.order_total),2) AS average_basket_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) x
    ON o.order_id = x.order_id
GROUP BY c.city;

-- =============================================
-- 7. ORDERS WITHOUT PAYMENT
-- =============================================

SELECT
    o.order_id,
    o.order_date,
    c.customer_name
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- =============================================
-- 8. CUSTOMERS WITH NO ORDERS
-- =============================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- =============================================
-- 9. PRODUCT CATEGORY REVENUE SHARE
-- =============================================

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        SUM(SUM(oi.quantity * oi.unit_price)) OVER(),
        2
    ) AS revenue_percentage
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category;

-- =============================================
-- 10. DAY WITH HIGHEST SALES
-- =============================================

SELECT TOP 1
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS daily_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC;

-- =============================================
-- 11. STRING, DATE AND MATHEMATICAL FUNCTIONS
-- =============================================

SELECT
    UPPER(c.customer_name) AS customer_name,
    CONCAT(c.customer_name,' - ',c.city) AS customer_details,
    DATEDIFF(DAY,c.created_at,GETDATE()) AS customer_age_days,
    FORMAT(o.order_date,'dd-MMM-yyyy') AS formatted_order_date,
    ROUND(SUM(oi.quantity * oi.unit_price),2) AS order_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_name,
    c.city,
    c.created_at,
    o.order_date;

-- =============================================
-- 12. NULL BEHAVIOUR DEMONSTRATION
-- =============================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_id) AS non_null_payment_ids,
    AVG(amount) AS average_payment
FROM payments;

-- =============================================
-- 13. FINAL TABLE VERIFICATION
-- =============================================

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

-- =============================================
-- END OF RETAIL SALES DATABASE
-- =============================================
