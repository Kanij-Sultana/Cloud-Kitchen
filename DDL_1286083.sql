

-- ***********************************
-- SQL DDL Script for CloudKitchen
-- ***********************************
/*	SQL Project Name : Cloud kitchen
	Trainee Name	 : Kanij sultana
	Trainee ID		 : 1286083      
	Batch ID		 : ESAD-CS/PNTL-M/63/01 

 */
-- Table of Contents:
-- SECTION 01: CREATE DATABASE
-- SECTION 02: CREATE TABLES
-- SECTION 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
-- SECTION 04: CREATE CLUSTERED AND NONCLUSTERED INDEX
-- SECTION 05: CREATE SEQUENCE & ALTER SEQUENCE
-- SECTION 06: CREATE A VIEW & ALTER VIEW
--   - ActiveOrders (WITH SCHEMABINDING)
-- SECTION 07: CREATE STORED PROCEDURES & ALTER STORED PROCEDURES
--   - GetCustomerOrders (Input Parameter)
--   - GetOrderTotalAmount (Output Parameter)
--   - GetOrdersCount (Return Value)
--   - ValidateOrderStatus (Raise Error)
-- SECTION 08: CREATE FUNCTION (SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
--   - GetOrderDiscount (Scalar Function)
--   - GetActiveOrders (Simple Table-Valued Function)
--   - GetOrderDetails (Multistatement Table-Valued Function)
-- SECTION 09: CREATE TRIGGER (FOR/AFTER TRIGGER)
--   - trg_AfterOrderInsert
-- SECTION 10: CREATE TRIGGER (INSTEAD OF TRIGGER)
--   - trg_InsteadOfOrderInsert


-- ***********************************
USE master
GO

-- SECTION 01: CREATE DATABASE
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'CloudKitchen')
BEGIN
    DROP DATABASE CloudKitchen;
END
GO

CREATE DATABASE CloudKitchen
ON 
PRIMARY ( 
	    NAME = CloudKitchen_Data, 
	    FILENAME = 'C:\\Program Files\\Microsoft SQL Server\\MSSQL16.MSSQLSERVER\\MSSQL\\DATA\\CloudKitchen_Data.mdf', 
	    SIZE = 500MB, 
	    MAXSIZE = 10GB, 
	    FILEGROWTH = 100MB
)
LOG ON ( 
	    NAME = CloudKitchen_Log, 
	    FILENAME = 'C:\\Program Files\\Microsoft SQL Server\\MSSQL16.MSSQLSERVER\\MSSQL\\DATA\\CloudKitchen_Log.ldf', 
	    SIZE = 100MB, 
	    MAXSIZE = 2GB, 
	    FILEGROWTH = 50MB
)
GO

USE CloudKitchen;
GO

-- SECTION 02: CREATE TABLES
-- Raw_Materials
CREATE TABLE Raw_Materials (
    MaterialID INT PRIMARY KEY IDENTITY,
    MaterialName VARCHAR(255) NOT NULL,
    MaterialDescription VARCHAR(500),
    UnitPrice DECIMAL(10, 2) NOT NULL, 
    QuantityInStock DECIMAL(10, 2) NOT NULL,  
    PurchaseDate DATE NOT NULL,
    SupplierName VARCHAR(255),
    SupplierContact VARCHAR(50),
    UnitOfMeasure VARCHAR(50)
);
GO

-- Cuisine_Categories
CREATE TABLE Cuisine_Categories (
    CategoryID INT PRIMARY KEY IDENTITY,
    CategoryName VARCHAR(255) NOT NULL,
    Description VARCHAR(500)
);
GO

-- Cuisines
CREATE TABLE Cuisines (
    CuisineID INT PRIMARY KEY IDENTITY,
    CategoryID INT FOREIGN KEY REFERENCES Cuisine_Categories(CategoryID),
    CuisineName VARCHAR(255) NOT NULL,
    CuisineDescription VARCHAR(500),
    Price DECIMAL(10, 2) NOT NULL,  
    PreparationTime INT,  
    Status VARCHAR(50)
);
GO

-- Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY,
    FirstName VARCHAR(255) NOT NULL,
    LastName VARCHAR(255) NOT NULL,
    Email VARCHAR(255),
    Phone VARCHAR(50),
    Address VARCHAR(500)
);
GO

-- Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATETIME NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    OrderStatus VARCHAR(50),  
    DeliveryAddress VARCHAR(500),
    DeliveryDate DATETIME,
    PaymentStatus VARCHAR(50)
);
GO

-- Order_Items
CREATE TABLE Order_Items (
    OrderItemID INT PRIMARY KEY IDENTITY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    CuisineID INT FOREIGN KEY REFERENCES Cuisines(CuisineID),
    Quantity INT NOT NULL,
    ItemPrice DECIMAL(10, 2) NOT NULL,  
    TotalPrice DECIMAL(10, 2) NOT NULL
);
GO

-- Receipts
CREATE TABLE Receipts (
    ReceiptID INT PRIMARY KEY IDENTITY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    PaymentMethod VARCHAR(50),  
    PaymentAmount DECIMAL(10, 2) NOT NULL,
    PaymentDate DATETIME NOT NULL,
    ReceiptStatus VARCHAR(50)
);
GO

-- Expenses
CREATE TABLE Expenses (
    ExpenseID INT PRIMARY KEY IDENTITY,
    ExpenseType VARCHAR(255),  
    Amount DECIMAL(10, 2) NOT NULL,
    ExpenseDate DATE NOT NULL,
    Description VARCHAR(500)
);
GO

-- Area
CREATE TABLE Area (
    AreaID INT IDENTITY PRIMARY KEY,
    AreaName VARCHAR(60)
);
GO

-- Material_Purchases
CREATE TABLE Material_Purchases (
    MaterialID INT FOREIGN KEY REFERENCES Raw_Materials(MaterialID),
    MaterialName VARCHAR(70),
    QuantityPurchased DECIMAL(10, 2) NOT NULL,
    PurchasePrice DECIMAL(10, 2) NOT NULL,  
    TotalCost DECIMAL(10, 2) NOT NULL,  
    PurchaseDate DATE NOT NULL
);
GO

-- Expense_Categories
CREATE TABLE Expense_Categories (
    CategoryID INT PRIMARY KEY IDENTITY,
    CategoryName VARCHAR(255) NOT NULL,
    Description VARCHAR(200) NOT NULL
);
GO

-- Expense_Transactions
CREATE TABLE Expense_Transactions (
    TransactionID INT PRIMARY KEY IDENTITY,
    ExpenseID INT FOREIGN KEY REFERENCES Expenses(ExpenseID),
    CategoryID INT FOREIGN KEY REFERENCES Expense_Categories(CategoryID),
    Amount DECIMAL(10, 2) NOT NULL,
    TransactionDate DATE NOT NULL,
    Description VARCHAR(500)
);
GO

-- Payments
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    PaymentMethod VARCHAR(50), 
    PaymentStatus VARCHAR(50), 
    PaymentAmount DECIMAL(10, 2),
    PaymentDate DATE DEFAULT GETDATE()
);
GO

-- Reviews
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ItemID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    ReviewText TEXT
);
GO

CREATE TABLE Coupons (
    CouponID INT IDENTITY,
    DiscountPercentage  DECIMAL (5,2),
    ValidityDate DATE
);
GO

-- SECTION 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
-- Modify Table Example
ALTER TABLE Orders
ADD Discount DECIMAL(10, 2);
GO

-- Drop Column Example
ALTER TABLE Customers
DROP COLUMN Email;
GO

-- SECTION 04: CREATE CLUSTERED AND NONCLUSTERED INDEX
CREATE CLUSTERED INDEX IDX_Coupon ON Coupons (CouponID);
GO
CREATE NONCLUSTERED INDEX IDX_OrderStatus ON Orders (OrderStatus);
GO

-- SECTION 05: CREATE SEQUENCE & ALTER SEQUENCE
CREATE SEQUENCE OrderSeq
START WITH 1
INCREMENT BY 1;
GO
ALTER SEQUENCE OrderSeq
RESTART WITH 100;
GO

-- SECTION 06: CREATE A VIEW & ALTER VIEW
CREATE VIEW ActiveOrders
WITH SCHEMABINDING
AS
SELECT OrderID, CustomerID, TotalAmount
FROM dbo.Orders
WHERE OrderStatus = 'Active';
GO

ALTER VIEW ActiveOrders
WITH SCHEMABINDING
AS
SELECT OrderID, CustomerID, TotalAmount
FROM dbo.Orders
WHERE OrderStatus = 'Active';
GO

-- SECTION 07: CREATE STORED PROCEDURES & ALTER STORED PROCEDURES
-- Stored Procedure with Input Parameter
CREATE PROCEDURE GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT * FROM Orders
    WHERE CustomerID = @CustomerID;
END
GO

-- Stored Procedure with Output Parameter
CREATE PROCEDURE GetOrderTotalAmount
    @OrderID INT,
    @TotalAmount DECIMAL(10, 2) OUTPUT
AS
BEGIN
    SELECT @TotalAmount = TotalAmount FROM Orders WHERE OrderID = @OrderID;
END
GO

-- Stored Procedure with Return Value
CREATE PROCEDURE GetOrdersCount
AS
BEGIN
    RETURN (SELECT COUNT(*) FROM Orders);
END
GO

-- Stored Procedure with Error Handling
CREATE PROCEDURE ValidateOrderStatus
    @OrderID INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Orders WHERE OrderID = @OrderID)
    BEGIN
        RAISERROR ('Order does not exist.', 16, 1);
        RETURN;
    END
    SELECT OrderStatus FROM Orders WHERE OrderID = @OrderID;
END
GO

-- SECTION 08: CREATE FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
-- Scalar Function
CREATE FUNCTION GetOrderDiscount (@OrderID INT)
RETURNS DECIMAL(10, 2)
AS
BEGIN
    DECLARE @Discount DECIMAL(10, 2);
    SELECT @Discount = Discount FROM Orders WHERE OrderID = @OrderID;
    RETURN @Discount;
END
GO

-- Simple Table-Valued Function
CREATE FUNCTION GetActiveOrders ()
RETURNS TABLE
AS
RETURN (
    SELECT OrderID, CustomerID, TotalAmount
    FROM Orders
    WHERE OrderStatus = 'Active'
);
GO

-- Multistatement Table-Valued Function
CREATE FUNCTION GetOrderDetails (@OrderID INT)
RETURNS @OrderDetails TABLE (
    ItemID INT,
    Quantity INT,
    ItemPrice DECIMAL(10, 2),
    TotalPrice DECIMAL(10, 2)
)
AS
BEGIN
    INSERT INTO @OrderDetails
    SELECT CuisineID, Quantity, ItemPrice, TotalPrice
    FROM Order_Items
    WHERE OrderID = @OrderID;
    RETURN;
END
GO

-- SECTION 09: CREATE TRIGGER (FOR/AFTER TRIGGER)
CREATE TRIGGER trg_AfterOrderInsert
ON Orders
AFTER INSERT
AS
BEGIN
    PRINT 'New order inserted.';
END
GO

-- SECTION 10: CREATE TRIGGER (INSTEAD OF TRIGGER)
CREATE TRIGGER trg_InsteadOfOrderInsert
ON Orders
INSTEAD OF INSERT
AS
BEGIN
    PRINT 'Order insertion intercepted.';
END
GO
