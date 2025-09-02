
-- ***********************************
-- SQL DML Script for CloudKitchen
-- ***********************************

/*  SQL Project Name: Cloud Kitchen
	Trainee Name	: kanij sultana   
	Trainee ID		: 1286083       
	Batch ID		: CS/PNTL-M/63/01 
*/
-------------------------------------------------------------------------

-- Table of Contents: DML

-- SECTION 01: INSERT DATA USING INSERT INTO KEYWORD
-- SECTION 02: INSERT DATA THROUGH STORED PROCEDURE
--   SUB SECTION 2.1: INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER
--   SUB SECTION 2.2: INSERT DATA USING SEQUENCE VALUE
-- SECTION 03: UPDATE DELETE DATA THROUGH STORED PROCEDURE
--   SUB SECTION 3.1: UPDATE DATA THROUGH STORED PROCEDURE
--   SUB SECTION 3.2: DELETE DATA THROUGH STORED PROCEDURE
--   SUB SECTION 3.3: STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR
-- SECTION 04: INSERT UPDATE DELETE DATA THROUGH VIEW
--   SUB SECTION 4.1: INSERT DATA THROUGH VIEW
--   SUB SECTION 4.2: UPDATE DATA THROUGH VIEW
--   SUB SECTION 4.3: DELETE DATA THROUGH VIEW
-- SECTION 05: RETRIEVE DATA USING FUNCTION (SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED)
-- SECTION 06: TEST TRIGGER (FOR/AFTER TRIGGER ON TABLE, INSTEAD OF TRIGGER ON TABLE & VIEW)
-- SECTION 07: QUERY
--   SUB SECTION 7.01: SELECT FROM TABLE
--   SUB SECTION 7.02: SELECT FROM VIEW
--   SUB SECTION 7.03: SELECT INTO
--   SUB SECTION 7.04: IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
--   SUB SECTION 7.05: INNER JOIN WITH GROUP BY CLAUSE
--   SUB SECTION 7.06: OUTER JOIN
--   SUB SECTION 7.07: CROSS JOIN
--   SUB SECTION 7.08: TOP CLAUSE WITH TIES
--   SUB SECTION 7.09: DISTINCT
--   SUB SECTION 7.10: COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR
--   SUB SECTION 7.11: LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
--   SUB SECTION 7.12: OFFSET FETCH
--   SUB SECTION 7.13: UNION
--   SUB SECTION 7.14: EXCEPT INTERSECT
--   SUB SECTION 7.15: AGGREGATE FUNCTIONS
--   SUB SECTION 7.16: GROUP BY & HAVING CLAUSE
--   SUB SECTION 7.17: ROLLUP & CUBE OPERATOR
--   SUB SECTION 7.18: GROUPING SETS
--   SUB SECTION 7.19: SUB-QUERIES (INNER, CORRELATED)
--   SUB SECTION 7.20: EXISTS
--   SUB SECTION 7.21: CTE
--   SUB SECTION 7.22: MERGE
--   SUB SECTION 7.23: BUILT IN FUNCTION
--   SUB SECTION 7.24: CASE
--   SUB SECTION 7.25: IIF
--   SUB SECTION 7.26: COALESCE & ISNULL
--   SUB SECTION 7.27: WHILE
--   SUB SECTION 7.28: GROUPING FUNCTION
--   SUB SECTION 7.29: RANKING FUNCTION
--   SUB SECTION 7.30: IF ELSE & PRINT
--   SUB SECTION 7.31: TRY CATCH
--   SUB SECTION 7.32: GOTO
--   SUB SECTION 7.33: WAITFOR
--   SUB SECTION 7.34: sp_helptext
--   SUB SECTION 7.35: TRANSACTION WITH SAVE POINT

-- ***********************************

USE CloudKitchen
GO

-- SECTION 01: INSERT DATA USING INSERT INTO KEYWORD
INSERT INTO Raw_Materials (MaterialName, MaterialDescription, UnitPrice, QuantityInStock, PurchaseDate, SupplierName, SupplierContact, UnitOfMeasure)
VALUES 
('Chal', 'Bangladeshi rice', 45.00, 500, '2024-12-01', 'Rafi Agro', '01711223344', 'Kilogram'),
('Dal', 'Red Lentils', 80.00, 300, '2024-12-01', 'Dhaka Suppliers', '01755667788', 'Kilogram'),
('Masala', 'Mixed Spices', 120.00, 150, '2024-12-01', 'Spice World', '01899887766', 'Kilogram'),
('Shorsher Tel', 'Mustard Oil', 180.00, 100, '2024-12-01', 'Bangla Oils', '01722334455', 'Liter'),
('Morich', 'Green Chillies', 60.00, 200, '2024-12-01', 'Farm Fresh', '01911224466', 'Kilogram');
GO

INSERT INTO Cuisine_Categories (CategoryName, Description)
VALUES 
('Deshi Food', 'Traditional Bangladeshi Cuisine'),
('Chinese', 'Popular Chinese Dishes'),
('Fast Food', 'Quick Snacks and Meals'),
('Indian', 'Indian Spicy Dishes'),
('Desserts', 'Bangladeshi Sweets and Desserts');
GO

INSERT INTO Cuisines (CategoryID, CuisineName, CuisineDescription, Price, PreparationTime, Status)
VALUES 
(1, 'Biriyani', 'Kacchi Biriyani with mutton', 250.00, 45, 'Available'),
(2, 'Fried Rice', 'Chinese-style fried rice with chicken', 150.00, 30, 'Available'),
(3, 'Burger', 'Beef burger with cheese', 120.00, 20, 'Available'),
(4, 'Paneer Butter Masala', 'Creamy curry with paneer', 180.00, 35, 'Available'),
(5, 'Roshogolla', 'Sweet Bangladeshi dessert', 60.00, 10, 'Available');
GO

INSERT INTO Customers (FirstName, LastName, Phone, Address)
VALUES 
('Rahim', 'Uddin', '01811223344', 'Mirpur, Dhaka'),
('Karim', 'Chowdhury', '01766554433', 'Uttara, Dhaka'),
('Shila', 'Akter', '01999887766', 'Dhanmondi, Dhaka'),
('Arif', 'Hossain', '01722334455', 'Chittagong'),
('Nusrat', 'Jahan', '01677889900', 'Sylhet');
GO

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress, DeliveryDate, PaymentStatus)
VALUES 
(1, '2024-12-02', 500.00, 'Delivered', 'Mirpur, Dhaka', '2024-12-03', 'Paid'),
(2, '2024-12-02', 250.00, 'Pending', 'Uttara, Dhaka', NULL, 'Unpaid'),
(3, '2024-12-02', 300.00, 'Delivered', 'Dhanmondi, Dhaka', '2024-12-03', 'Paid'),
(4, '2024-12-02', 400.00, 'Processing', 'Chittagong', NULL, 'Unpaid'),
(5, '2024-12-02', 200.00, 'Delivered', 'Sylhet', '2024-12-03', 'Paid');
GO

INSERT INTO Order_Items (OrderID, CuisineID, Quantity, ItemPrice, TotalPrice)
VALUES 
(1, 1, 2, 250.00, 500.00),
(2, 3, 1, 120.00, 120.00),
(3, 2, 2, 150.00, 300.00),
(4, 4, 2, 180.00, 360.00),
(5, 5, 3, 60.00, 180.00);
GO

INSERT INTO Receipts (OrderID, PaymentMethod, PaymentAmount, PaymentDate, ReceiptStatus)
VALUES 
(1, 'Cash', 500.00, '2024-12-03', 'Completed'),
(2, 'Bkash', 250.00, '2024-12-03', 'Pending'),
(3, 'Nagad', 300.00, '2024-12-03', 'Completed'),
(4, 'Card', 400.00, '2024-12-03', 'Pending'),
(5, 'Cash', 200.00, '2024-12-03', 'Completed');
GO

INSERT INTO Expenses (ExpenseType, Amount, ExpenseDate, Description)
VALUES 
('Raw Material Purchase', 5000.00, '2024-12-01', 'Monthly purchase of raw materials'),
('Staff Salary', 30000.00, '2024-12-01', 'Salary payment for kitchen staff'),
('Rent', 15000.00, '2024-12-01', 'Monthly rent for kitchen space'),
('Utilities', 5000.00, '2024-12-01', 'Electricity and water bills'),
('Marketing', 3000.00, '2024-12-01', 'Advertisement and promotions');
GO

INSERT INTO Area (AreaName)
VALUES 
('Mirpur'),
('Uttara'),
('Dhanmondi'),
('Chittagong'),
('Sylhet');
GO

INSERT INTO Material_Purchases (MaterialID, MaterialName, QuantityPurchased, PurchasePrice, TotalCost, PurchaseDate)
VALUES 
(1, 'Chal', 100.00, 45.00, 4500.00, '2024-12-01'),
(2, 'Dal', 50.00, 80.00, 4000.00, '2024-12-01'),
(3, 'Masala', 30.00, 120.00, 3600.00, '2024-12-01'),
(4, 'Shorsher Tel', 20.00, 180.00, 3600.00, '2024-12-01'),
(5, 'Morich', 50.00, 60.00, 3000.00, '2024-12-01');
GO

INSERT INTO Expense_Categories (CategoryName, Description)
VALUES 
('Raw Material', 'Cost related to raw materials'),
('Salaries', 'Staff salary expenses'),
('Rent', 'Monthly rent for space'),
('Utilities', 'Electricity, water, and gas'),
('Marketing', 'Advertising and promotional activities');
GO

INSERT INTO Expense_Transactions (ExpenseID, CategoryID, Amount, TransactionDate, Description)
VALUES 
(1, 1, 5000.00, '2024-12-01', 'Raw material purchase for December'),
(2, 2, 30000.00, '2024-12-01', 'Staff salary for December'),
(3, 3, 15000.00, '2024-12-01', 'Rent for December'),
(4, 4, 5000.00, '2024-12-01', 'Utilities for December'),
(5, 5, 3000.00, '2024-12-01', 'Marketing for December');
GO

INSERT INTO Payments (OrderID, PaymentMethod, PaymentStatus, PaymentAmount, PaymentDate)
VALUES 
(1, 'Cash', 'Paid', 500.00, '2024-12-03'),
(2, 'Bkash', 'Unpaid', 250.00, '2024-12-03'),
(3, 'Nagad', 'Paid', 300.00, '2024-12-03'),
(4, 'Card', 'Unpaid', 400.00, '2024-12-03'),
(5, 'Cash', 'Paid', 200.00, '2024-12-03');
GO

INSERT INTO Reviews (CustomerID, OrderID, ItemID, Rating, ReviewText)
VALUES 
(1, 1, 1, 5, 'Excellent quality biriyani!'),
(2, 2, 3, 4, 'Good burger but a bit pricey.'),
(3, 3, 2, 5, 'Loved the fried rice, will order again!'),
(4, 4, 4, 3, 'Paneer curry was okay, but could be better.'),
(5, 5, 5, 5, 'Roshogolla was delicious!');
GO

-- SECTION 02: USING STORED PROCEDURES

-- Example: Using GetCustomerOrders
EXEC GetCustomerOrders @CustomerID = 1;

-- Example: Using GetOrderTotalAmount
DECLARE @TotalAmount DECIMAL(10, 2);
EXEC GetOrderTotalAmount @OrderID = 1, @TotalAmount = @TotalAmount OUTPUT;
PRINT 'Total Amount: ' + CAST(@TotalAmount AS VARCHAR);

-- Example: Using GetOrdersCount
DECLARE @OrdersCount INT;
EXEC @OrdersCount = GetOrdersCount;
PRINT 'Total Orders: ' + CAST(@OrdersCount AS VARCHAR);

-- Example: Using ValidateOrderStatus
EXEC ValidateOrderStatus @OrderID = 1;

-- SECTION 04: USING VIEWS

-- Example: Querying ActiveOrders View
SELECT * FROM ActiveOrders;

-- SECTION 05: RETRIEVE DATA USING FUNCTIONS

-- Example: Using Scalar Function GetOrderDiscount
DECLARE @Discount DECIMAL(10, 2);
SET @Discount = dbo.GetOrderDiscount(1);
PRINT 'Order Discount: ' + CAST(@Discount AS VARCHAR);

-- Example: Using Simple Table-Valued Function GetActiveOrders
SELECT * FROM dbo.GetActiveOrders();

-- Example: Using Multistatement Table-Valued Function GetOrderDetails
SELECT * FROM dbo.GetOrderDetails(1);

-- SECTION 06: TEST TRIGGERS

-- Example: Insert into Orders to Trigger trg_AfterOrderInsert
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress, DeliveryDate, PaymentStatus)
VALUES (1, GETDATE(), 100.00, 'Pending', '123 Main St', GETDATE() + 3, 'Unpaid');

-- Example: Insert into Orders to Trigger trg_InsteadOfOrderInsert
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress, DeliveryDate, PaymentStatus)
VALUES (2, GETDATE(), 200.00, 'Completed', '456 Elm St', GETDATE() + 5, 'Paid');

-- SECTION 07: QUERY EXAMPLES

-- 7.01: SELECT FROM TABLE
SELECT * FROM Customers;

-- 7.02: SELECT FROM VIEW
SELECT * FROM ActiveOrders;

-- 7.03: SELECT INTO
SELECT CustomerID, FirstName, LastName
INTO TempCustomers
FROM Customers;

-- 7.04: IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
SELECT Customers.FirstName, Orders.TotalAmount
FROM Customers, Orders
WHERE Customers.CustomerID = Orders.CustomerID
ORDER BY Orders.TotalAmount DESC;

-- 7.05: INNER JOIN WITH GROUP BY CLAUSE
SELECT C.CategoryName, COUNT(OI.OrderItemID) AS TotalItems
FROM Cuisine_Categories C
INNER JOIN Cuisines CU ON C.CategoryID = CU.CategoryID
INNER JOIN Order_Items OI ON CU.CuisineID = OI.CuisineID
GROUP BY C.CategoryName;

-- 7.06: OUTER JOIN
SELECT C.FirstName, O.TotalAmount
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID;

-- 7.07: CROSS JOIN
SELECT C.CustomerID, A.AreaName
FROM Customers C
CROSS JOIN Area A;

-- 7.08: TOP CLAUSE WITH TIES
SELECT TOP 5 WITH TIES OrderID, TotalAmount
FROM Orders
ORDER BY TotalAmount DESC;

-- 7.09: DISTINCT
SELECT DISTINCT OrderStatus
FROM Orders;

-- 7.10: COMPARISON, LOGICAL (AND OR NOT), & BETWEEN OPERATOR
SELECT *
FROM Orders
WHERE TotalAmount BETWEEN 100 AND 500 AND OrderStatus = 'Active';

-- 7.11: LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
-- LIKE Operator
-- Example: Find customers whose first name starts with 'J'
SELECT * 
FROM Customers 
WHERE FirstName LIKE 'J%';

-- Example: Find customers whose last name ends with 'son'
SELECT * 
FROM Customers 
WHERE LastName LIKE '%son';

-- Example: Find customers whose email contains 'gmail'
SELECT * 
FROM Customers 
WHERE FirstName LIKE '%s%';

-- IN Operator
-- Example: Find customers with specific CustomerID values
SELECT * 
FROM Customers 
WHERE CustomerID IN (1, 3, 5);

-- Example: Find customers with specific first names
SELECT * 
FROM Customers 
WHERE FirstName IN ('John', 'Jane', 'Emily');

-- NOT IN Operator
-- Example: Find customers whose CustomerID is not in the specified list
SELECT * 
FROM Customers 
WHERE CustomerID NOT IN (2, 4, 6);

-- Example: Find customers whose first name is not in the specified list
SELECT * 
FROM Customers 
WHERE FirstName NOT IN ('Michael', 'Sarah', 'Robert');

-- IS NULL Clause
-- Example: Find customers whose email is not provided
SELECT * 
FROM Customers 
WHERE FirstName IS NULL;

-- IS NOT NULL Clause
-- Example: Find customers whose phone number is available
SELECT * 
FROM Customers 
WHERE Phone IS NOT NULL;


-- 7.12: OFFSET FETCH
SELECT OrderID, TotalAmount
FROM Orders
ORDER BY TotalAmount DESC
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;

-- 7.13: UNION
SELECT FirstName, LastName FROM Customers
UNION
SELECT SupplierName, NULL FROM Raw_Materials;

-- 7.14: EXCEPT INTERSECT
SELECT CustomerID FROM Customers
EXCEPT
SELECT CustomerID FROM Orders;

SELECT CustomerID FROM Customers
INTERSECT
SELECT CustomerID FROM Orders;

-- 7.15: AGGREGATE FUNCTIONS
SELECT AVG(TotalAmount) AS AvgAmount, SUM(TotalAmount) AS TotalRevenue
FROM Orders;

-- 7.16: GROUP BY & HAVING CLAUSE
SELECT CustomerID, COUNT(OrderID) AS OrderCount
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 5;

-- 7.17: ROLLUP & CUBE OPERATOR
SELECT OrderItemID, SUM(TotalPrice) AS Revenue
FROM Order_Items
GROUP BY ROLLUP (OrderItemID);

SELECT OrderItemID, SUM(TotalPrice) AS Revenue
FROM Order_Items
GROUP BY CUBE (OrderItemID);

-- 7.18: GROUPING SETS
SELECT OrderItemID, SUM(TotalPrice) AS Revenue
FROM Order_Items
GROUP BY GROUPING SETS ((OrderItemID), ());

-- 7.19: SUB-QUERIES (INNER, CORRELATED)
SELECT * FROM Orders
WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

SELECT C.FirstName, C.LastName
FROM Customers C
WHERE EXISTS (SELECT 1 FROM Orders O WHERE O.CustomerID = C.CustomerID);

-- 7.20: EXISTS
SELECT OrderID
FROM Orders
WHERE EXISTS (SELECT 1 FROM Customers WHERE Customers.CustomerID = Orders.CustomerID);

-- 7.21: CTE
WITH ActiveCustomerOrders AS (
    SELECT CustomerID, COUNT(OrderID) AS OrderCount
    FROM Orders
    WHERE OrderStatus = 'Active'
    GROUP BY CustomerID
)
SELECT * FROM ActiveCustomerOrders;

-- 7.22: MERGE
-- Create a temporary table for new and updated orders
CREATE TABLE #TempOrders (
    OrderID INT,
    CustomerID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10, 2),
    OrderStatus VARCHAR(50),
    DeliveryAddress VARCHAR(500),
    DeliveryDate DATETIME,
    PaymentStatus VARCHAR(50)
);

-- Insert sample data into TempOrders
INSERT INTO #TempOrders (OrderID, CustomerID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress, DeliveryDate, PaymentStatus)
VALUES
(1, 1, '2023-12-01', 150.00, 'Pending', '123 Elm Street', '2023-12-05', 'Unpaid'), -- Updated order
(3, 2, '2023-12-02', 250.00, 'Completed', '456 Oak Avenue', '2023-12-06', 'Paid'), -- New order
(4, 3, '2023-12-03', 300.00, 'Processing', '789 Pine Road', '2023-12-07', 'Unpaid'); -- New order

-- MERGE statement to update or insert into Orders
MERGE INTO Orders AS Target
USING #TempOrders AS Source
ON Target.OrderID = Source.OrderID

-- Update existing orders
WHEN MATCHED THEN
    UPDATE SET 
        Target.CustomerID = Source.CustomerID,
        Target.OrderDate = Source.OrderDate,
        Target.TotalAmount = Source.TotalAmount,
        Target.OrderStatus = Source.OrderStatus,
        Target.DeliveryAddress = Source.DeliveryAddress,
        Target.DeliveryDate = Source.DeliveryDate,
        Target.PaymentStatus = Source.PaymentStatus

-- Insert new orders
WHEN NOT MATCHED BY TARGET THEN
    INSERT (CustomerID, OrderDate, TotalAmount, OrderStatus, DeliveryAddress, DeliveryDate, PaymentStatus)
    VALUES (Source.CustomerID, Source.OrderDate, Source.TotalAmount, Source.OrderStatus, Source.DeliveryAddress, Source.DeliveryDate, Source.PaymentStatus);
GO

-- 7.23: BUILT-IN FUNCTION
SELECT LEN(FirstName) AS NameLength FROM Customers;

-- 7.24: CASE
SELECT OrderID,
       CASE WHEN TotalAmount > 500 THEN 'High'
            WHEN TotalAmount > 100 THEN 'Medium'
            ELSE 'Low'
       END AS OrderCategory
FROM Orders;

-- 7.25: IIF
SELECT IIF(TotalAmount > 500, 'High', 'Low') AS OrderCategory
FROM Orders;

-- 7.26: COALESCE & ISNULL
SELECT COALESCE(Email, 'No Email Provided') AS ContactEmail
FROM Customers;

-- 7.27: WHILE
DECLARE @Counter INT = 1;
WHILE @Counter <= 5
BEGIN
    PRINT 'Counter: ' + CAST(@Counter AS VARCHAR);
    SET @Counter = @Counter + 1;
END;

-- 7.28: GROUPING FUNCTION
SELECT OrderItemID, 
       GROUPING(OrderItemID) AS IsSummary
FROM Order_Items
GROUP BY ROLLUP (OrderItemID);

-- 7.29: RANKING FUNCTION
SELECT CustomerID, TotalAmount, RANK() OVER (ORDER BY TotalAmount DESC) AS Rank
FROM Orders;

-- 7.30: IF ELSE & PRINT
IF EXISTS (SELECT 1 FROM Orders WHERE TotalAmount > 1000)
    PRINT 'High Value Orders Exist';
ELSE
    PRINT 'No High Value Orders';

-- 7.31: TRY CATCH
BEGIN TRY
    DELETE FROM Orders WHERE OrderID = 1;
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;

-- 7.32: GOTO
DECLARE @Condition INT = 0;
IF @Condition = 1 GOTO Success;
PRINT 'Condition not met';
GOTO EndProcess;

Success:
PRINT 'Condition met';
EndProcess:
PRINT 'Process ended';

-- 7.33: WAITFOR
WAITFOR DELAY '00:00:05';
PRINT 'Waited 5 seconds';

-- 7.34: sp_helptext
EXEC sp_helptext 'GetCustomerOrders';

-- 7.35: TRANSACTION WITH SAVEPOINT
BEGIN TRANSACTION;
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus) VALUES (1, GETDATE(), 200, 'Pending');
SAVE TRANSACTION SavePoint1;
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus) VALUES (2, GETDATE(), 300, 'Completed');
ROLLBACK TRANSACTION SavePoint1;
COMMIT TRANSACTION;






   

