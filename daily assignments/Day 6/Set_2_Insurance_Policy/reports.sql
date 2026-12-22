
CREATE DATABASE InsuranceDB;
GO

USE InsuranceDB;
GO

-- TABLE CREATION

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    date_of_birth DATE
);

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30),
    customer_id INT,
    product_id INT,
    agent_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE premiums (
    premium_id INT PRIMARY KEY,
    policy_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_status VARCHAR(30),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    settlement_date DATE,
    claim_status VARCHAR(30),
    damage_category VARCHAR(50),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

-- SAMPLE DATA

INSERT INTO customers VALUES
(1,'Arun','1995-05-10'),
(2,'Bala','1985-08-15'),
(3,'Kumar','1970-03-20'),
(4,'Priya','2000-11-25'),
(5,'Divya','1990-07-12');

INSERT INTO agents VALUES
(101,'Ramesh'),
(102,'Suresh'),
(103,'Mahesh'),
(104,'Karthik');

INSERT INTO products VALUES
(1,'Health Insurance'),
(2,'Life Insurance'),
(3,'Vehicle Insurance');

INSERT INTO policies VALUES
(1001,'POL1001',1,1,101,'2025-01-01',DATEADD(DAY,10,CAST(GETDATE() AS DATE)),'Active'),
(1002,'POL1002',1,2,101,'2025-03-01',DATEADD(DAY,60,CAST(GETDATE() AS DATE)),'Active'),
(1003,'POL1003',2,1,102,'2025-02-01',DATEADD(DAY,20,CAST(GETDATE() AS DATE)),'Active'),
(1004,'POL1004',3,3,103,'2024-01-01',DATEADD(DAY,-20,CAST(GETDATE() AS DATE)),'Expired'),
(1005,'POL1005',4,2,104,'2025-05-01',DATEADD(DAY,90,CAST(GETDATE() AS DATE)),'Active'),
(1006,'POL1006',5,3,102,'2025-06-01',DATEADD(DAY,15,CAST(GETDATE() AS DATE)),'Active');

INSERT INTO premiums VALUES
(1,1001,12000,DATEADD(DAY,-100,CAST(GETDATE() AS DATE)),'Paid'),
(2,1002,20000,DATEADD(DAY,-90,CAST(GETDATE() AS DATE)),'Paid'),
(3,1003,15000,DATEADD(DAY,-80,CAST(GETDATE() AS DATE)),'Paid'),
(4,1004,10000,DATEADD(DAY,-70,CAST(GETDATE() AS DATE)),'Paid'),
(5,1005,25000,DATEADD(DAY,-60,CAST(GETDATE() AS DATE)),'Paid'),
(6,1006,18000,DATEADD(DAY,-50,CAST(GETDATE() AS DATE)),'Paid');

INSERT INTO claims VALUES
(1,1001,5000,DATEADD(DAY,-40,CAST(GETDATE() AS DATE)),DATEADD(DAY,-30,CAST(GETDATE() AS DATE)),'Settled','Medical'),
(2,1002,8000,DATEADD(DAY,-35,CAST(GETDATE() AS DATE)),DATEADD(DAY,-20,CAST(GETDATE() AS DATE)),'Settled','Accident'),
(3,1003,4000,DATEADD(DAY,-25,CAST(GETDATE() AS DATE)),NULL,'Pending','Medical'),
(4,1004,3000,DATEADD(DAY,-20,CAST(GETDATE() AS DATE)),DATEADD(DAY,-10,CAST(GETDATE() AS DATE)),'Settled','Vehicle');

-- QUERY 1: POLICIES EXPIRING IN NEXT 30 DAYS

SELECT
    policy_id,
    policy_number,
    customer_id,
    end_date
FROM policies
WHERE end_date >= CAST(GETDATE() AS DATE)
AND end_date <= DATEADD(DAY,30,CAST(GETDATE() AS DATE))
AND status = 'Active';

-- QUERY 2: PREMIUM COLLECTED PER PRODUCT

SELECT
    pr.product_name,
    SUM(pm.amount) AS total_premium_collected
FROM products pr
JOIN policies p
    ON pr.product_id = p.product_id
JOIN premiums pm
    ON p.policy_id = pm.policy_id
WHERE pm.payment_status = 'Paid'
GROUP BY pr.product_name;

-- QUERY 3: CUSTOMERS WITH MORE THAN ONE ACTIVE POLICY

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(p.policy_id) > 1;

-- QUERY 4: CLAIM RATIO PER PRODUCT

SELECT
    pr.product_name,
    SUM(ISNULL(cl.claim_amount,0)) AS total_claim_amount,
    SUM(pm.amount) AS total_premium,
    ROUND(
        SUM(ISNULL(cl.claim_amount,0)) * 100.0 /
        NULLIF(SUM(pm.amount),0),2
    ) AS claim_ratio_percentage
FROM products pr
JOIN policies p
    ON pr.product_id = p.product_id
JOIN premiums pm
    ON p.policy_id = pm.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE pm.payment_status = 'Paid'
GROUP BY pr.product_name;

-- QUERY 5: POLICIES WITHOUT CLAIMS

SELECT
    p.policy_id,
    p.policy_number,
    p.status
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

-- QUERY 6: AVERAGE PREMIUM BY AGE BAND

SELECT
    CASE
        WHEN DATEDIFF(YEAR,c.date_of_birth,GETDATE()) < 30
            THEN 'Below 30'
        WHEN DATEDIFF(YEAR,c.date_of_birth,GETDATE()) < 50
            THEN '30-49'
        ELSE '50 and Above'
    END AS age_band,
    ROUND(AVG(pm.amount),2) AS average_premium
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
JOIN premiums pm
    ON p.policy_id = pm.policy_id
WHERE pm.payment_status = 'Paid'
GROUP BY
    CASE
        WHEN DATEDIFF(YEAR,c.date_of_birth,GETDATE()) < 30
            THEN 'Below 30'
        WHEN DATEDIFF(YEAR,c.date_of_birth,GETDATE()) < 50
            THEN '30-49'
        ELSE '50 and Above'
    END;

-- QUERY 7: MONTHLY NEW POLICIES

SELECT
    FORMAT(start_date,'yyyy-MM') AS policy_month,
    COUNT(*) AS new_policies
FROM policies
GROUP BY FORMAT(start_date,'yyyy-MM')
ORDER BY policy_month;

-- QUERY 8: TOP 5 AGENTS BY PREMIUM

SELECT TOP 5
    a.agent_id,
    a.agent_name,
    SUM(pm.amount) AS total_premium
FROM agents a
JOIN policies p
    ON a.agent_id = p.agent_id
JOIN premiums pm
    ON p.policy_id = pm.policy_id
WHERE pm.payment_status = 'Paid'
GROUP BY a.agent_id,a.agent_name
ORDER BY total_premium DESC;

-- STRING, DATE AND CASE FUNCTIONS

SELECT
    CONCAT('****',RIGHT(p.policy_number,4)) AS masked_policy_number,
    UPPER(c.customer_name) AS customer_name,
    DATEDIFF(DAY,p.start_date,GETDATE()) AS policy_age_days,
    CASE
        WHEN p.end_date < CAST(GETDATE() AS DATE)
            THEN 'Expired'
        WHEN p.end_date <= DATEADD(DAY,30,CAST(GETDATE() AS DATE))
            THEN 'Expiring Soon'
        ELSE 'Active'
    END AS policy_due_status
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id;

-- WHERE VS HAVING DEMONSTRATION

-- WHERE filters individual records before grouping.

SELECT
    policy_id,
    SUM(amount) AS total_paid
FROM premiums
WHERE payment_status = 'Paid'
GROUP BY policy_id;

-- HAVING filters groups after grouping.

SELECT
    policy_id,
    SUM(amount) AS total_paid
FROM premiums
WHERE payment_status = 'Paid'
GROUP BY policy_id
HAVING SUM(amount) > 15000;
