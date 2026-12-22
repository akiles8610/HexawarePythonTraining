
CREATE DATABASE RetailInventoryDB;
GO

USE RetailInventoryDB;
GO

-- 1. CREATE TABLES

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY IDENTITY(1,1),
    SupplierName VARCHAR(100) NOT NULL,
    SupplierPhone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY IDENTITY(1,1),
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    SKU VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,

    CONSTRAINT FK_Product_Category
    FOREIGN KEY (CategoryID)
    REFERENCES Category(CategoryID)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,

    CONSTRAINT FK_Product_Supplier
    FOREIGN KEY (SupplierID)
    REFERENCES Supplier(SupplierID)
    ON DELETE NO ACTION
    ON UPDATE CASCADE
);

CREATE TABLE Inventory (
    SKU VARCHAR(20) NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ReorderLevel INT NOT NULL DEFAULT 5,

    PRIMARY KEY (SKU, WarehouseID),

    CONSTRAINT FK_Inventory_Product
    FOREIGN KEY (SKU)
    REFERENCES Product(SKU)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT FK_Inventory_Warehouse
    FOREIGN KEY (WarehouseID)
    REFERENCES Warehouse(WarehouseID)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT CHK_Inventory_Quantity
    CHECK (Quantity >= 0),

    CONSTRAINT CHK_Inventory_ReorderLevel
    CHECK (ReorderLevel >= 0)
);

-- 2. VIEW TABLES

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- 3. DESCRIBE TABLES

EXEC sp_help 'Category';
EXEC sp_help 'Supplier';
EXEC sp_help 'Warehouse';
EXEC sp_help 'Product';
EXEC sp_help 'Inventory';

-- 4. INSERT CATEGORY DATA

INSERT INTO Category (CategoryName) VALUES
('Electronics'),
('Accessories'),
('Furniture'),
('Clothing'),
('Footwear'),
('Groceries'),
('Home Appliances'),
('Sports'),
('Books'),
('Stationery');

SELECT * FROM Category;

-- 5. INSERT SUPPLIER DATA

INSERT INTO Supplier (SupplierName, SupplierPhone) VALUES
('ABC Suppliers', '9876543210'),
('XYZ Suppliers', '9876543211'),
('Global Traders', '9876543212'),
('Prime Distributors', '9876543213'),
('Metro Supplies', '9876543214'),
('National Traders', '9876543215'),
('Smart Wholesale', '9876543216'),
('Best Products', '9876543217'),
('City Distributors', '9876543218'),
('Universal Supplies', '9876543219');

SELECT * FROM Supplier;

-- 6. INSERT WAREHOUSE DATA

INSERT INTO Warehouse (WarehouseName) VALUES
('Chennai'),
('Coimbatore'),
('Bangalore'),
('Mumbai'),
('Delhi'),
('Hyderabad'),
('Kochi'),
('Pune'),
('Kolkata'),
('Madurai');

SELECT * FROM Warehouse;

-- 7. INSERT PRODUCT DATA

INSERT INTO Product (SKU, ProductName, CategoryID, SupplierID) VALUES
('P101', 'Laptop', 1, 1),
('P102', 'Mouse', 2, 2),
('P103', 'Keyboard', 2, 3),
('P104', 'Office Chair', 3, 4),
('P105', 'T Shirt', 4, 5),
('P106', 'Running Shoes', 5, 6),
('P107', 'Rice Bag', 6, 7),
('P108', 'Washing Machine', 7, 8),
('P109', 'Football', 8, 9),
('P110', 'Notebook', 10, 10);

SELECT * FROM Product;

-- 8. INSERT INVENTORY DATA

INSERT INTO Inventory (SKU, WarehouseID, Quantity, ReorderLevel) VALUES
('P101', 1, 20, 5),
('P102', 1, 50, 10),
('P103', 2, 30, 8),
('P104', 3, 15, 5),
('P105', 4, 100, 20),
('P106', 5, 40, 10),
('P107', 6, 200, 50),
('P108', 7, 12, 3),
('P109', 8, 25, 5),
('P110', 9, 75, 15);

SELECT * FROM Inventory;

-- 9. COUNT RECORDS

SELECT COUNT(*) AS TotalCategories FROM Category;
SELECT COUNT(*) AS TotalSuppliers FROM Supplier;
SELECT COUNT(*) AS TotalWarehouses FROM Warehouse;
SELECT COUNT(*) AS TotalProducts FROM Product;
SELECT COUNT(*) AS TotalInventory FROM Inventory;

-- 10. TEST PRIMARY KEY CONSTRAINT

BEGIN TRY
    INSERT INTO Product
    (SKU, ProductName, CategoryID, SupplierID)
    VALUES
    ('P101', 'Gaming Laptop', 1, 1);
END TRY
BEGIN CATCH
    PRINT 'Primary Key Error: ' + ERROR_MESSAGE();
END CATCH;

-- 11. TEST FOREIGN KEY CONSTRAINT

BEGIN TRY
    INSERT INTO Inventory
    (SKU, WarehouseID, Quantity, ReorderLevel)
    VALUES
    ('P999', 1, 10, 5);
END TRY
BEGIN CATCH
    PRINT 'Foreign Key Error: ' + ERROR_MESSAGE();
END CATCH;

-- 12. TEST CHECK CONSTRAINT

BEGIN TRY
    INSERT INTO Inventory
    (SKU, WarehouseID, Quantity, ReorderLevel)
    VALUES
    ('P102', 2, -50, 10);
END TRY
BEGIN CATCH
    PRINT 'Check Constraint Error: ' + ERROR_MESSAGE();
END CATCH;

-- 13. TEST NOT NULL CONSTRAINT

BEGIN TRY
    INSERT INTO Supplier
    (SupplierName, SupplierPhone)
    VALUES
    (NULL, '9876500000');
END TRY
BEGIN CATCH
    PRINT 'NOT NULL Error: ' + ERROR_MESSAGE();
END CATCH;

-- 14. DISPLAY ALL TABLES

SELECT * FROM Category;
SELECT * FROM Supplier;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Inventory;

-- 15. SELECT SUPPLIER

SELECT * FROM Supplier
WHERE SupplierID = 1;

-- 16. UPDATE SUPPLIER

UPDATE Supplier
SET SupplierPhone = '9999888877'
WHERE SupplierID = 1;

SELECT * FROM Supplier
WHERE SupplierID = 1;

-- 17. SELECT PRODUCTS USING IN

SELECT * FROM Product
WHERE SKU IN ('P109', 'P110');

-- 18. SELECT INVENTORY USING IN

SELECT * FROM Inventory
WHERE SKU IN ('P109', 'P110');

-- 19. DELETE PRODUCTS

DELETE FROM Product
WHERE SKU IN ('P109', 'P110');

-- 20. VERIFY DELETED PRODUCTS

SELECT * FROM Product
WHERE SKU IN ('P109', 'P110');

SELECT * FROM Product;

-- 21. VERIFY INVENTORY

SELECT * FROM Inventory;

-- 22. DISPLAY SUPPLIERS

SELECT * FROM Supplier;
