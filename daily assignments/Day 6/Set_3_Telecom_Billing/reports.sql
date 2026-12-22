
-- =============================================
-- TELECOM MANAGEMENT DATABASE
-- MICROSOFT SQL SERVER
-- =============================================

-- DATABASE CREATION

IF DB_ID('TelecomDB') IS NULL
BEGIN
    CREATE DATABASE TelecomDB;
END;
GO

USE TelecomDB;
GO

-- =============================================
-- TABLE CREATION
-- =============================================

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(100),
    data_limit_gb DECIMAL(10,2)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100),
    circle VARCHAR(50),
    plan_id INT,

    CONSTRAINT FK_subscribers_plans
    FOREIGN KEY (plan_id)
    REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    record_id INT PRIMARY KEY,
    subscriber_id INT,
    call_date DATETIME,
    duration_minutes DECIMAL(10,2),
    data_used_mb DECIMAL(10,2),

    CONSTRAINT FK_call_records_subscribers
    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),

    CONSTRAINT FK_invoices_subscribers
    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id)
);

-- =============================================
-- SAMPLE DATA
-- =============================================

INSERT INTO plans VALUES
(1,'Basic Plan',2.00),
(2,'Standard Plan',5.00),
(3,'Premium Plan',10.00);

INSERT INTO subscribers VALUES
(101,'Arun','Tamil Nadu',1),
(102,'Bala','Kerala',2),
(103,'Kumar','Tamil Nadu',3),
(104,'Priya','Karnataka',2),
(105,'Divya','Kerala',1),
(106,'Ravi','Tamil Nadu',3);

INSERT INTO call_records VALUES
(1,101,'2026-01-05 10:00:00',10,500),
(2,101,'2026-01-06 11:00:00',15,700),
(3,102,'2026-01-07 12:00:00',20,1000),
(4,102,'2026-01-08 13:00:00',25,1500),
(5,103,'2026-01-09 14:00:00',30,4000),
(6,103,'2026-01-10 15:00:00',35,5000),
(7,104,'2026-02-05 10:00:00',12,2000),
(8,104,'2026-02-06 11:00:00',18,1800),
(9,105,'2026-02-07 12:00:00',8,500),
(10,105,'2026-02-08 13:00:00',10,600),
(11,101,'2026-02-09 14:00:00',20,1000),
(12,103,'2026-02-10 15:00:00',25,3000);

INSERT INTO invoices VALUES
(1001,101,'2026-01-01','2026-01-15',299,'Paid'),
(1002,102,'2026-01-01','2026-01-15',499,'Paid'),
(1003,103,'2026-01-01','2026-01-15',999,'Paid'),
(1004,104,'2026-02-01','2026-02-15',499,'Unpaid'),
(1005,105,'2026-02-01','2026-02-15',299,'Paid'),
(1006,106,'2026-02-01','2026-02-15',999,'Unpaid');

-- =============================================
-- QUERY 1: TOTAL CALL MINUTES PER PLAN
-- =============================================

SELECT
    p.plan_name,
    SUM(cr.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s
    ON p.plan_id = s.plan_id
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_name;

-- =============================================
-- QUERY 2: SUBSCRIBERS EXCEEDING DATA LIMIT
-- =============================================

SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb,
    ROUND(SUM(cr.data_used_mb)/1024.0,2) AS total_data_used_gb
FROM subscribers s
JOIN plans p
    ON s.plan_id = p.plan_id
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb
HAVING SUM(cr.data_used_mb) > p.data_limit_gb * 1024;

-- =============================================
-- QUERY 3: MONTH-WISE REVENUE
-- =============================================

SELECT
    FORMAT(invoice_date,'yyyy-MM') AS revenue_month,
    SUM(amount) AS monthly_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY FORMAT(invoice_date,'yyyy-MM')
ORDER BY revenue_month;

-- =============================================
-- QUERY 4: INVOICES OVERDUE BY MORE THAN 15 DAYS
-- =============================================

SELECT
    invoice_id,
    subscriber_id,
    due_date,
    amount,
    payment_status
FROM invoices
WHERE payment_status = 'Unpaid'
AND due_date < DATEADD(DAY,-15,CAST(GETDATE() AS DATE));

-- =============================================
-- QUERY 5: SUBSCRIBERS WITH NO USAGE
-- =============================================

SELECT
    s.subscriber_id,
    s.subscriber_name
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;

-- =============================================
-- QUERY 6: AVERAGE REVENUE PER USER BY CIRCLE
-- =============================================

SELECT
    s.circle,
    ROUND(
        SUM(i.amount) * 1.0 /
        NULLIF(COUNT(DISTINCT s.subscriber_id),0),2
    ) AS average_revenue_per_user
FROM subscribers s
JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
WHERE i.payment_status = 'Paid'
GROUP BY s.circle;

-- =============================================
-- QUERY 7: PLAN POPULARITY
-- =============================================

SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s
    ON p.plan_id = s.plan_id
GROUP BY p.plan_name
ORDER BY total_subscribers DESC;

-- =============================================
-- QUERY 8: TOP 10 DATA CONSUMERS
-- =============================================

SELECT TOP 10
    s.subscriber_id,
    s.subscriber_name,
    ROUND(SUM(cr.data_used_mb)/1024.0,2) AS total_data_used_gb
FROM subscribers s
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name
ORDER BY total_data_used_gb DESC;

-- =============================================
-- STRING AND DATE FUNCTIONS
-- =============================================

SELECT
    CONCAT(
        'INV-',
        RIGHT(CONCAT('000000',CAST(invoice_id AS VARCHAR(10))),6)
    ) AS formatted_invoice_number,

    subscriber_id,

    FORMAT(invoice_date,'dd-MMM-yyyy') AS invoice_date,

    DATEDIFF(DAY,due_date,GETDATE()) AS days_from_due_date,

    CASE
        WHEN payment_status = 'Paid'
            THEN 'Paid'
        WHEN due_date < CAST(GETDATE() AS DATE)
            THEN 'Overdue'
        ELSE 'Due Soon'
    END AS due_date_status

FROM invoices;

-- =============================================
-- NULL EFFECT ON SUM AND AVG
-- =============================================

SELECT
    s.subscriber_id,
    s.subscriber_name,
    COUNT(*) AS total_rows,
    COUNT(cr.data_used_mb) AS non_null_usage_records,
    SUM(cr.data_used_mb) AS total_data_usage,
    AVG(cr.data_used_mb) AS average_data_usage
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name
ORDER BY s.subscriber_id;

-- =============================================
-- FINAL TABLE VERIFICATION
-- =============================================

SELECT * FROM plans;
SELECT * FROM subscribers;
SELECT * FROM call_records;
SELECT * FROM invoices;

-- =============================================
-- END OF TELECOM DATABASE
-- =============================================
