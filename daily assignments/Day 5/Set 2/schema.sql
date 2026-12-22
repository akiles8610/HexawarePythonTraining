
-- =============================================
-- BANK MANAGEMENT SYSTEM
-- MS SQL SERVER VERSION
-- =============================================

CREATE DATABASE BankManagementDB;
GO

USE BankManagementDB;
GO

-- =============================================
-- 1. CREATE TABLES
-- =============================================

CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE Branch (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE RelationshipManager (
    ManagerID INT IDENTITY(1,1) PRIMARY KEY,
    ManagerName VARCHAR(100) NOT NULL,
    BranchID INT NOT NULL,

    CONSTRAINT fk_manager_branch
    FOREIGN KEY (BranchID)
    REFERENCES Branch(BranchID)
    ON UPDATE CASCADE
    ON DELETE NO ACTION
);

CREATE TABLE AccountType (
    AccountTypeID INT IDENTITY(1,1) PRIMARY KEY,
    AccountTypeName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Account (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    AccountTypeID INT NOT NULL,
    ManagerID INT NOT NULL,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    OpenedDate DATE NOT NULL,

    CONSTRAINT fk_account_customer
    FOREIGN KEY (CustomerID)
    REFERENCES Customer(CustomerID)
    ON UPDATE CASCADE
    ON DELETE NO ACTION,

    CONSTRAINT fk_account_type
    FOREIGN KEY (AccountTypeID)
    REFERENCES AccountType(AccountTypeID)
    ON UPDATE CASCADE
    ON DELETE NO ACTION,

    CONSTRAINT fk_account_manager
    FOREIGN KEY (ManagerID)
    REFERENCES RelationshipManager(ManagerID)
    ON UPDATE CASCADE
    ON DELETE NO ACTION
);

-- =============================================
-- 2. CREATE INSERT TRIGGER
-- =============================================

GO

CREATE TRIGGER check_savings_balance_insert
ON Account
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE AccountTypeID = 1
        AND Balance < 0
    )
    BEGIN
        ROLLBACK TRANSACTION;

        THROW 50001,
        'Savings account balance cannot be negative',
        1;
    END
END;
GO

-- =============================================
-- 3. CREATE UPDATE TRIGGER
-- =============================================

CREATE TRIGGER check_savings_balance_update
ON Account
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE AccountTypeID = 1
        AND Balance < 0
    )
    BEGIN
        ROLLBACK TRANSACTION;

        THROW 50002,
        'Savings account balance cannot be negative',
        1;
    END
END;
GO

-- =============================================
-- 4. VIEW TABLES
-- =============================================

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- =============================================
-- 5. DESCRIBE ACCOUNT TABLE
-- =============================================

EXEC sp_help 'Account';

-- =============================================
-- 6. VIEW FOREIGN KEY CONSTRAINTS
-- =============================================

SELECT
    fk.name AS CONSTRAINT_NAME,
    tp.name AS TABLE_NAME,
    tr.name AS REFERENCED_TABLE_NAME
FROM sys.foreign_keys fk
JOIN sys.tables tp
    ON fk.parent_object_id = tp.object_id
JOIN sys.tables tr
    ON fk.referenced_object_id = tr.object_id;

-- =============================================
-- 7. VIEW TRIGGERS
-- =============================================

SELECT
    name AS TriggerName,
    OBJECT_NAME(parent_id) AS TableName
FROM sys.triggers
WHERE parent_id = OBJECT_ID('Account');

-- =============================================
-- 8. CREATE TESTOPERATIONS TABLE
-- =============================================

CREATE TABLE TestOperations (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

-- =============================================
-- 9. INSERT RECORDS
-- =============================================

INSERT INTO TestOperations (Name)
VALUES
('Arun'),
('Priya'),
('Kumar'),
('Ravi'),
('Suresh');

SELECT * FROM TestOperations;

-- =============================================
-- 10. DELETE OPERATION
-- =============================================

DELETE FROM TestOperations
WHERE ID = 3;

SELECT * FROM TestOperations;

INSERT INTO TestOperations (Name)
VALUES ('Akilesh');

SELECT * FROM TestOperations;

-- =============================================
-- 11. TRUNCATE OPERATION
-- =============================================

TRUNCATE TABLE TestOperations;

SELECT * FROM TestOperations;

INSERT INTO TestOperations (Name)
VALUES ('Manoj');

SELECT * FROM TestOperations;

-- =============================================
-- 12. TRANSACTION AND ROLLBACK
-- =============================================

BEGIN TRANSACTION;

DELETE FROM TestOperations;

SELECT * FROM TestOperations;

ROLLBACK TRANSACTION;

SELECT * FROM TestOperations;

-- =============================================
-- 13. DROP TABLE
-- =============================================

DROP TABLE TestOperations;

-- =============================================
-- 14. VIEW REMAINING TABLES
-- =============================================

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- =============================================
-- 15. INSERT ACCOUNT TYPES
-- =============================================

INSERT INTO AccountType (AccountTypeName)
VALUES
('Savings'),
('Current');

SELECT * FROM AccountType;

-- =============================================
-- 16. INSERT BRANCHES
-- =============================================

INSERT INTO Branch (BranchName)
VALUES
('Gandhipuram'),
('RS Puram'),
('Peelamedu');

SELECT * FROM Branch;

-- =============================================
-- 17. INSERT RELATIONSHIP MANAGERS
-- =============================================

INSERT INTO RelationshipManager (ManagerName, BranchID)
VALUES
('Ravi', 1),
('Kumar', 2),
('Suresh', 3);

SELECT * FROM RelationshipManager;

-- =============================================
-- 18. INSERT CUSTOMERS
-- =============================================

INSERT INTO Customer (CustomerName, Address)
VALUES
('Arun', 'Coimbatore'),
('Priya', 'Chennai'),
('Kumar', 'Udumalpet');

SELECT * FROM Customer;

-- =============================================
-- 19. INSERT ACCOUNTS
-- =============================================

INSERT INTO Account
(AccountNumber, CustomerID, AccountTypeID, ManagerID, Balance, OpenedDate)
VALUES
('ACC1001', 1, 1, 1, 25000.00, '2026-07-10'),
('ACC1002', 2, 2, 2, 50000.00, '2026-08-15'),
('ACC1003', 1, 1, 1, 15000.00, '2026-09-20'),
('ACC1004', 3, 1, 3, 30000.00, '2026-10-05'),
('ACC1005', 2, 1, 2, 12000.00, '2026-11-12');

SELECT * FROM Account;

-- =============================================
-- 20. SELECT ACCOUNT
-- =============================================

SELECT * FROM Account
WHERE AccountNumber = 'ACC1001';

-- =============================================
-- 21. UPDATE ACCOUNT BALANCE
-- =============================================

UPDATE Account
SET Balance = 28000.00
WHERE AccountNumber = 'ACC1001';

SELECT AccountNumber, Balance
FROM Account
WHERE AccountNumber = 'ACC1001';

-- =============================================
-- 22. SELECT ACCOUNT BEFORE DELETE
-- =============================================

SELECT * FROM Account
WHERE AccountNumber = 'ACC1005';

-- =============================================
-- 23. DELETE ACCOUNT
-- =============================================

DELETE FROM Account
WHERE AccountNumber = 'ACC1005';

-- =============================================
-- 24. VERIFY DELETED ACCOUNT
-- =============================================

SELECT * FROM Account
WHERE AccountNumber = 'ACC1005';

-- =============================================
-- 25. AND OPERATOR
-- =============================================

SELECT *
FROM Account
WHERE AccountTypeID = 1
AND Balance > 20000;

-- =============================================
-- 26. OR OPERATOR
-- =============================================

SELECT *
FROM Account
WHERE AccountTypeID = 1
OR Balance > 40000;

-- =============================================
-- 27. IN OPERATOR
-- =============================================

SELECT *
FROM Account
WHERE CustomerID IN (1, 2);

-- =============================================
-- 28. BETWEEN OPERATOR
-- =============================================

SELECT *
FROM Account
WHERE Balance BETWEEN 15000 AND 30000;

-- =============================================
-- 29. DATE BETWEEN OPERATOR
-- =============================================

SELECT *
FROM Account
WHERE OpenedDate BETWEEN '2026-07-01' AND '2026-09-30'
AND Balance > 10000;

-- =============================================
-- END OF BANK MANAGEMENT SYSTEM
-- =============================================
