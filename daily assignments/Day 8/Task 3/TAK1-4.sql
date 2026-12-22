
IF DB_ID('RetailInventoryDay8_Set3_J8') IS NULL
    CREATE DATABASE RetailInventoryDay8_Set3_J8;
GO

USE RetailInventoryDay8_Set3_J8;
GO

-- DROP PROCEDURE
IF OBJECT_ID('reserve_retail_stock', 'P') IS NOT NULL
    DROP PROCEDURE reserve_retail_stock;
GO

-- DROP TABLES
IF OBJECT_ID('order_lines', 'U') IS NOT NULL
    DROP TABLE order_lines;

IF OBJECT_ID('orders', 'U') IS NOT NULL
    DROP TABLE orders;

IF OBJECT_ID('sales', 'U') IS NOT NULL
    DROP TABLE sales;

IF OBJECT_ID('products', 'U') IS NOT NULL
    DROP TABLE products;
GO

-- TABLE CREATION
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name VARCHAR(100),
    order_date DATE
);

CREATE TABLE order_lines (
    line_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE sales (
    sales_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    sale_month DATE,
    quantity INT,
    revenue DECIMAL(10,2),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
GO

-- INSERT PRODUCTS
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 20),
(2, 'Mobile', 'Electronics', 15),
(3, 'Headphones', 'Electronics', 8),
(4, 'Rice Bag', 'Grocery', 100),
(5, 'Cooking Oil', 'Grocery', 40),
(6, 'Sugar', 'Grocery', 20);
GO

-- STORED PROCEDURE
CREATE PROCEDURE reserve_retail_stock
    @p_customer_name VARCHAR(100),
    @p_product_id INT,
    @p_quantity INT,
    @p_unit_price DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @v_stock INT;
    DECLARE @v_order_id INT;
    DECLARE @v_rows INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @p_quantity <= 0
        BEGIN
            THROW 50001, 'Quantity must be greater than zero', 1;
        END;

        SET @v_stock = NULL;

        SELECT @v_stock = stock
        FROM products WITH (UPDLOCK, HOLDLOCK)
        WHERE product_id = @p_product_id;

        IF @v_stock IS NULL
        BEGIN
            THROW 50002, 'Product not found', 1;
        END;

        IF @v_stock < @p_quantity
        BEGIN
            THROW 50003, 'Insufficient stock', 1;
        END;

        INSERT INTO orders (customer_name, order_date)
        VALUES (@p_customer_name, CAST(GETDATE() AS DATE));

        SET @v_order_id = SCOPE_IDENTITY();

        UPDATE products
        SET stock = stock - @p_quantity
        WHERE product_id = @p_product_id
          AND stock >= @p_quantity;

        SET @v_rows = @@ROWCOUNT;

        IF @v_rows <> 1
        BEGIN
            THROW 50004, 'Stock reservation failed', 1;
        END;

        INSERT INTO order_lines
        (order_id, product_id, quantity, unit_price)
        VALUES
        (@v_order_id, @p_product_id, @p_quantity, @p_unit_price);

        COMMIT TRANSACTION;

        SELECT
            'ORDER SUCCESSFUL' AS result,
            @v_order_id AS order_id,
            @p_product_id AS product_id,
            @p_quantity AS reserved_quantity;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SELECT
            'ROLLBACK SUCCESSFUL - STOCK AND ORDER DATA UNCHANGED' AS result;
    END CATCH;
END;
GO

-- SUCCESSFUL STOCK RESERVATION
EXEC reserve_retail_stock 'Arun', 1, 2, 50000.00;

-- FAILED STOCK RESERVATION
EXEC reserve_retail_stock 'Bala', 3, 100, 1500.00;
GO

-- DISPLAY PRODUCTS
SELECT *
FROM products
ORDER BY product_id;

-- DISPLAY ORDERS
SELECT * FROM orders;

-- DISPLAY ORDER LINES
SELECT * FROM order_lines;

-- PRODUCTS BELOW THEIR CATEGORY AVERAGE STOCK
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.stock,
    category_average.average_stock
FROM products p
JOIN (
    SELECT category, AVG(stock) AS average_stock
    FROM products
    GROUP BY category
) category_average
    ON p.category = category_average.category
WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.stock;
GO

-- INSERT SALES DATA
INSERT INTO sales (product_id, sale_month, quantity, revenue)
VALUES
(1, '2026-01-01', 10, 500000.00),
(1, '2026-02-01', 12, 600000.00),
(1, '2026-03-01', 15, 750000.00),
(1, '2026-04-01', 8, 400000.00),
(2, '2026-01-01', 20, 300000.00),
(2, '2026-02-01', 25, 375000.00),
(2, '2026-03-01', 18, 270000.00),
(2, '2026-04-01', 30, 450000.00),
(3, '2026-01-01', 15, 45000.00),
(3, '2026-02-01', 20, 60000.00),
(3, '2026-03-01', 25, 75000.00),
(3, '2026-04-01', 10, 30000.00),
(4, '2026-01-01', 50, 25000.00),
(4, '2026-02-01', 60, 30000.00),
(4, '2026-03-01', 70, 35000.00),
(4, '2026-04-01', 80, 40000.00),
(5, '2026-01-01', 40, 80000.00),
(5, '2026-02-01', 35, 70000.00),
(5, '2026-03-01', 50, 100000.00),
(5, '2026-04-01', 45, 90000.00),
(6, '2026-01-01', 30, 30000.00),
(6, '2026-02-01', 25, 25000.00),
(6, '2026-03-01', 40, 40000.00),
(6, '2026-04-01', 35, 35000.00);
GO

-- TOP 3 PRODUCTS BY SALES IN EACH CATEGORY
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(s.revenue) AS total_sales
    FROM products p
    JOIN sales s
        ON p.product_id = s.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),
RankedProducts AS (
    SELECT
        product_id,
        product_name,
        category,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM ProductSales
)
SELECT
    product_id,
    product_name,
    category,
    total_sales,
    sales_rank
FROM RankedProducts
WHERE sales_rank <= 3
ORDER BY category, sales_rank;

-- MONTHLY SALES ANALYSIS USING LAG AND LEAD
WITH MonthlySales AS (
    SELECT
        product_id,
        sale_month,
        SUM(revenue) AS monthly_revenue
    FROM sales
    GROUP BY product_id, sale_month
)
SELECT
    p.product_name,
    ms.sale_month,
    ms.monthly_revenue,
    LAG(ms.monthly_revenue) OVER (
        PARTITION BY ms.product_id
        ORDER BY ms.sale_month
    ) AS previous_month_sales,
    LEAD(ms.monthly_revenue) OVER (
        PARTITION BY ms.product_id
        ORDER BY ms.sale_month
    ) AS next_month_sales,
    ms.monthly_revenue -
    LAG(ms.monthly_revenue) OVER (
        PARTITION BY ms.product_id
        ORDER BY ms.sale_month
    ) AS month_on_month_change
FROM MonthlySales ms
JOIN products p
    ON ms.product_id = p.product_id
ORDER BY p.product_name, ms.sale_month;
