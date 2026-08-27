CREATE DATABASE Inventory_DB;								-- Create Database 
USE Inventory_DB;											-- Use Database

															-- Warehouse Table
CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY,
    WarehouseName VARCHAR(100),
    WarehouseAddress VARCHAR(200),
    RegionID INT
);

															-- Region Table
CREATE TABLE Region (
    RegionID INT PRIMARY KEY,
    RegionName VARCHAR(100),
    CountryName VARCHAR(100),
    State VARCHAR(100),
    City VARCHAR(100),
    PostalCode VARCHAR(20)
);

															-- Product Table
CREATE TABLE Product (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(200),
    CategoryName VARCHAR(100),
    ProductDescription TEXT,
    ProductStandardCost DECIMAL(10,2),
    ProductListPrice DECIMAL(10,2),
    Profit DECIMAL(10,2)
);

															-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT
);

															-- OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailsID INT PRIMARY KEY,
    ProductID VARCHAR(10),
    OrderItemQuantity INT,
    PerUnitPrice DECIMAL(10,2),
    OrderStatus VARCHAR(50),
    OrderID INT,
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

															-- Employee Table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    EmployeeEmail VARCHAR(100) UNIQUE,
    EmployeePhone BIGINT,
    EmployeeHireDate DATE,
    EmployeeJobTitle VARCHAR(100),
    WarehouseID INT,
    FOREIGN KEY (WarehouseID)
        REFERENCES Warehouse(WarehouseID)
);

															-- Customer Table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerEmail VARCHAR(150),
    CustomerPhone VARCHAR(20),
    CustomerAddress VARCHAR(200),
    CustomerCreditLimit DECIMAL(10,2)
);
																	-- BASIC Syntax:-

SHOW TABLES;
SELECT * FROM customer;
SELECT * FROM employee;
SELECT * FROM orders;
SELECT * FROM warehouse;
SELECT * FROM region;
SELECT * FROM product;
SELECT * FROM orderdetails;

RENAME TABLE region TO Regions;												-- Rename Table
RENAME TABLE Regions TO region;							

ALTER TABLE customer														-- ADD Column 
ADD Gender VARCHAR(10);

ALTER TABLE customer														-- DROP Column
DROP COLUMN Gender;

ALTER TABLE Customer														-- Add Column 	
ADD RegionID INT;

ALTER TABLE Customer														-- JOIN the Table Customer and Region.
ADD CONSTRAINT FK_Customer_Region
FOREIGN KEY (RegionID)
REFERENCES Region(RegionID);

ALTER TABLE Warehouse														-- JOIN the Table Warehouse and Region.
ADD CONSTRAINT fk_warehouse_region
FOREIGN KEY (RegionID) 
REFERENCES Region(RegionID);


UPDATE Customer																-- Update the Region column in Customer
SET RegionID = 1;															-- In Customer table -> region all the Rows were 1

SET @num := 0;																-- Autoincrement in the region column 1 - 400

UPDATE Customer
SET RegionID = (@num := @num + 1)
ORDER BY CustomerID;


SHOW CREATE TABLE Customer;													-- To check which datatype we have used 
SHOW CREATE TABLE region;

ALTER TABLE Customer														-- Drop the Foreign key from the table 
DROP FOREIGN KEY customer_ibfk_1;

ALTER TABLE Customer
DROP COLUMN RegionID;
																			-- CRUD Operations Example
-- Insert
INSERT INTO Region 
VALUES (401, 'North America', 'USA', 'California', 'San Francisco', '99236');

-- Update
UPDATE Customer SET CustomerCreditLimit = 6000 								--  CustomerCreditLimit was 5000 we have update to 6000
WHERE CustomerID = 2301;  

-- Delete
DELETE FROM Region WHERE RegionID = 401;

-- Select
SELECT CustomerName, CustomerCreditLimit FROM Customer 
WHERE CustomerCreditLimit >=5000;

																			-- Data Cleaning Example
DELETE FROM Customer 
WHERE CustomerEmail IS NULL; -- remove invalid rows

																			-- String Functions 
-- UPPER () - Convert to Uppercase

SELECT CustomerName, UPPER(CustomerName) AS CustName
FROM customer;

-- LOWER () - Convert to Lowercase

SELECT EmployeeName, LOWER(EmployeeName) AS EmpName
FROM employee;

-- LENGTH () – Count Characters

SELECT EmployeeName, LENGTH(EmployeeName) AS Name_Length
FROM employee;

-- CONCAT() - Join Strings

SELECT CONCAT(EmployeeName, ' - ' ,EmployeeHireDate) AS Employee_Details
FROM employee;

-- TRIM() - Remove Spaces

SELECT TRIM('       SQL CAPSTONE PROJECT             ') AS Result;

SELECT CONCAT(TRIM(EmployeeID), ' - ', TRIM(EmployeeName)) AS EmpDetails
FROM employee;

																				-- Data Functions - 

-- Find the number of days since each order was placed.
SELECT OrderID,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder  	-- 
FROM Orders;

-- Display the current date.
SELECT CURDATE();

-- Display the current date and time.
SELECT NOW();

-- Extract the year from OrderDate.
SELECT OrderID, Year(OrderDate) AS OrderYear
FROM orders;

-- Extract the month from OrderDate.
SELECT OrderID, MONTH(OrderDate) AS OrderMonth
FROM orders;

-- Find orders placed on a Sunday.
SELECT * FROM Orders
WHERE DAYNAME(OrderDate) = 'Sunday';

																					-- Numeric Functions 

-- ROUND 					-- Rounds a number to a specified number of decimal places.
SELECT ProductName, ROUND(Profit, 0) AS RoundProfit
FROM product;

-- FLOOR					-- Returns the largest integer less than or equal to the number.
SELECT ProductName, FLOOR(ProductListPrice) AS FloorPrice
FROM product;

-- CEIL 					--Returns the smallest integer greater than or equal to the number.
SELECT ProductName, CEIL(ProductStandardCost) AS CeilPrice
FROM product;

-- POWER() 					-- Raises a number to a specified power.
SELECT ProductID, POWER(OrderItemQuantity, 2) AS QuantitySquared
FROM OrderDetails;

-- ABS						-- Returns the absolute value of a number
SELECT OrderID, ABS(PerUnitPrice - 500) AS PriceDeviation
FROM OrderDetails;

																						-- Filtering 

-- EQUAL 
SELECT * FROM employee					-- This will show the data of Accountant Department
WHERE EmployeeJobTitle = 'Accountant';

-- BETWEEN  
SELECT * FROM employee
WHERE EmployeeHireDate BETWEEN '2016-04-01' AND '2016-06-01';

-- IN 
SELECT * FROM employee 
WHERE EmployeeJobTitle IN ('President', 'Accountant');

-- LIKE 
SELECT * FROM customer 
WHERE CustomerName LIKE 'F%';   -- Customer Name Starts with F

SELECT * FROM customer
WHERE CustomerName LIKE '%Z';	-- Customer Name Ends with Z

SELECT * FROM employee
WHERE EmployeeName LIKE'%ba%'; 	-- Employee Name Contains 'ba'

-- AND / OR 

SELECT * FROM employee 
WHERE EmployeeJobTitle = 'Accountant' AND  EmployeeHireDate > '2016-06-01';

SELECT * FROM employee
WHERE EmployeeJobTitle = 'President' OR EmployeeJobTitle = 'Marketing Manager';

																							-- Sorting
                                                                                    
SELECT * FROM customer 					-- Arrange the Customer Credit Limit in Descending Order.
ORDER BY CustomerCreditLimit DESC;     

SELECT * FROM employee					-- Arrange the Employee Hire Date in Ascending Order and LIMIT upto 5.
ORDER BY EmployeeHireDate ASC
LIMIT 5;	

SELECT * FROM customer  				-- Skip First 5 Rows , then get next 5 rows
LIMIT 5 OFFSET 5;	  
											
SELECT CustomerName, CustomerCreditLimit				-- Customers sorted by credit limit
FROM customer 
ORDER BY CustomerCreditLimit DESC;

																					-- Aggregation Exampple

-- SUM 
SELECT CategoryName, SUM(Profit) AS TotalProfit
FROM product
GROUP BY CategoryName;

-- COUNT 

SELECT CategoryName, COUNT(ProductID) AS ProductCount
FROM product
GROUP BY CategoryName;

-- MIN & MAX

SELECT CategoryName, MIN(Profit) AS MinProfit
FROM Product
GROUP BY CategoryName;

SELECT CategoryName, MAX(Profit) AS MaxProfit
FROM Product
GROUP BY CategoryName;

SELECT CategoryName, MIN(Profit) AS MinProfit , MAX(Profit) AS MaxProfit
FROM Product
GROUP BY CategoryName;

-- HAVING WITH SUM
														-- Categories with total profit above 10,000
SELECT CategoryName, SUM(Profit) AS TotalProfit
FROM product
GROUP BY CategoryName
HAVING SUM(Profit) > 10000;

-- HAVING WITH AVG

SELECT CategoryName, AVG(Profit) AS AvgProfit
FROM Product
GROUP BY CategoryName
HAVING AVG(Profit) > 200;

-- HAVING WITH COUNT

SELECT CategoryName, COUNT(ProductID) AS ProductCount
FROM Product
GROUP BY CategoryName
HAVING COUNT(ProductID) >50;

SELECT WarehouseID, COUNT(EmployeeID) AS EmployeeCount
FROM employee
GROUP BY WarehouseID;

-- GROUP BY Multiple Column 

SELECT CategoryName, ProductName, SUM(Profit) AS TotalProfit
FROM Product
GROUP BY CategoryName, ProductName;

																					-- JOINS 

-- LEFT JOIN

SELECT c.CustomerName, o.OrderID
FROM Customer c
LEFT JOIN Orders o
ON c.CustomerName = o.OrderID;

-- RIGHT JOIN

SELECT o.OrderID, od.ProductID
FROM Orders o
RIGHT JOIN OrderDetails od ON o.OrderID = od.OrderID;

-- Show each customer with their orders ?

SELECT c.CustomerID,c.CustomerName, o.OrderID, o.OrderDate
FROM customer c
INNER JOIN orders o
ON c.CustomerID = o.CustomerID;

-- List all orders with product names and quantities ?

SELECT o.OrderID, p.Productname, od.OrderItemQuantity
FROM orders o
INNER JOIN product p
INNER JOIN orderdetails od
ON od.ProductID = p.ProductID;

-- Find customers who never placed an order ?

SELECT c.CustomerID, c.CustomerName    									-- No Null values
FROM Customer c
LEFT JOIN orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- Count employees per warehouse ?

SELECT DISTINCT w.warehouseName, COUNT(e.EmployeeID) AS EmployeeCount
FROM warehouse w
LEFT JOIN employee e
ON w.warehouseID = e.warehouseID
GROUP BY w.warehouseID; 

-- Count of Customers per Region ?

SELECT r.RegionName, COUNT(c.CustomerID) AS CustCount
FROM Customer c
LEFT JOIN region r
ON r.regionID = c.regionID
GROUP BY r.RegionName;

-- Employees per Warehouse per Region ?

SELECT r.RegionName, w.WarehouseName, COUNT(e.EmployeeName) AS EmployeeCount
FROM region r
INNER JOIN Warehouse w
ON r.RegionID = w.regionID
LEFT JOIN employee e
ON w.WarehouseID = e.WarehouseID
GROUP BY r.RegionName, w.WarehouseName;

																						-- SUBQUARIES 
-- Customers with Orders in 2017 ?

SELECT CustomerID, CustomerName 
FROM Customer
WHERE CustomerID IN (
	SELECT CustomerID 
    FROM Orders 
    WHERE YEAR(OrderDate) = 2017);
    
-- Products with Above-Average Profit ?
 
SELECT ProductName, Profit
FROM Product
WHERE Profit > (
	SELECT AVG (Profit)
    FROM Product
    );
    
-- Top Customer by Credit Limit?

SELECT CustomerID, CustomerName, CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit = (
	SELECT MAX(CustomerCreditLimit)
    FROM Customer
    );
    
-- Orders Larger than Average Quantity?

SELECT OrderID, OrderItemQuantity
FROM orderdetails
WHERE OrderItemQuantity > (
	SELECT AVG(OrderItemQuantity)
    FROM orderdetails
    );
    
-- Find customers with orders?

SELECT CustomerID, CustomerName
FROM Customer 
WHERE CustomerID IN (
	SELECT CustomerID 
    FROM Orders
    );
    	
																						-- SET OPERATORS
-- UNION
-- Combine customers with either very high or very low credit limits?

SELECT CustomerID, CustomerName, CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit > 3000
UNION 
SELECT CustomerID, CustomerName, CustomerCreditLimit
FROM Customer
WHERE CustomerCreditLimit < 1000;

-- UNION ALL
-- Same as UNION, but keeps duplicates?

SELECT CustomerID, CustomerName, CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit > 3000
UNION ALL
SELECT CustomerID, CustomerName, CustomerCreditLimit
FROM Customer
WHERE CustomerCreditLimit < 1000;

-- INTERSECT
-- Customers who appear in both sets?
SELECT CustomerID, CustomerName,  CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit > 3000
INTERSECT
SELECT CustomerID, CustomerName,  CustomerCreditLimit 
FROM Customer 
WHERE CustomerCreditLimit < 1000;

-- EXCEPT
-- Customers with high credit limits but not low ones?
SELECT CustomerID, CustomerName,  CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit > 3000
EXCEPT
SELECT CustomerID, CustomerName,  CustomerCreditLimit
FROM Customer 
WHERE CustomerCreditLimit < 1000;

-- Products ordered vs. never ordered?
SELECT ProductID 
FROM Product
EXCEPT
SELECT ProductID 
FROM OrderDetails;

-- Customers who placed orders in 2017 or 2018?
SELECT CustomerID , OrderDate
FROM Orders 
WHERE YEAR(OrderDate) = 2017
UNION
SELECT CustomerID, OrderDate
FROM Orders 
WHERE YEAR(OrderDate) = 2018;

-- Customers who ordered in 2017 but not in 2018?

SELECT CustomerID
FROM Orders 
WHERE YEAR(OrderDate) = 2017
EXCEPT
SELECT CustomerID
FROM Orders 
WHERE YEAR(OrderDate) = 2018
LIMIT 5;

																				-- CTE(Common Table Expression)
-- Clean Orders (Removes duplicates and creates a temporary result set)

WITH CleanOrders AS (
    SELECT DISTINCT OrderID, CustomerID
    FROM Orders
)
SELECT * FROM CleanOrders;

-- Find average profit per category?

WITH CategoryProfit AS (
    SELECT CategoryName, AVG(Profit) AS AvgProfit
    FROM Product
    GROUP BY CategoryName
)
SELECT * FROM CategoryProfit WHERE AvgProfit > 200;

-- Combine customers and their orders?

WITH CustomerOrders AS (
	SELECT c.CustomerID, c.CustomerName, o.OrderID, o.OrderDate
    FROM Customer c
    INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
    )
    SELECT * FROM CustomerOrders WHERE YEAR(OrderDate) = 2017;
    
-- Employee Count per Warehouse?

WITH WarehouseEmployees AS (
    SELECT w.WarehouseName, COUNT(e.EmployeeID) AS EmployeeCount
    FROM Warehouse w
    LEFT JOIN Employee e ON w.WarehouseID = e.WarehouseID
    GROUP BY w.WarehouseName
)
SELECT * FROM WarehouseEmployees;

																						-- Window Functions
-- ROW_NUMBER
-- Rank orders per customer by date?

SELECT CustomerID, OrderDate,
       ROW_NUMBER() OVER (
       PARTITION BY CustomerID 
       ORDER BY OrderDate
       ) 
			AS OrderRank
FROM Orders;

-- RANK
-- Rank products by profit?

SELECT ProductID, ProductName, Profit,
       RANK() OVER (
       ORDER BY Profit DESC
       ) 
			AS ProfitRank
FROM Product
LIMIT 7;

-- DENSE_RANK 
-- Similar to RANK but no gaps in ranking

SELECT ProductID, ProductName, Profit,
       DENSE_RANK() OVER (
       ORDER BY Profit DESC
       ) 
			AS ProfitRank
FROM Product
LIMIT 5;

-- SUM 
-- Running total of order amounts per customer?

SELECT o.CustomerID,
       o.OrderID,
       SUM(od.OrderItemQuantity * od.PerUnitPrice)
       OVER (
           PARTITION BY o.CustomerID
           ORDER BY o.OrderDate
       ) AS RunningTotal
FROM Orders o
INNER JOIN OrderDetails od
ON o.OrderID = od.OrderID;

-- AVG 
-- Average profit per category, shown alongside each product?

SELECT CategoryName, ProductName, Profit,
       AVG(Profit) OVER (
       PARTITION BY CategoryName
       ) 
			AS AvgCategoryProfit
FROM Product;


-- LEAD
-- Show next order date for each customer

SELECT CustomerID, OrderDate,
       LEAD(OrderDate) OVER ( 
       PARTITION BY CustomerID 
       ORDER BY OrderDate
       ) 
			AS NextOrderDate
FROM Orders;

-- Top 3 orders per customer

WITH RankedOrders AS (
    SELECT CustomerID, OrderID, OrderDate,
           ROW_NUMBER() OVER (
				PARTITION BY CustomerID 
                ORDER BY OrderDate 
                DESC
                ) 
					AS OrderRank
    FROM Orders
)
SELECT CustomerID, OrderID, OrderDate
FROM RankedOrders
WHERE OrderRank <= 3;

																					-- Stored Procedure
-- STORED PROCEDURE WITHOUT PARAMETER
																		
DELIMITER //

CREATE PROCEDURE GetAllCustomer()
BEGIN
    SELECT * FROM Customer;
END //

DELIMITER ;

-- Call procedure
CALL GetAllCustomer();

-- SINGLE PARAMETER STORED PROCEDURE

DELIMITER //
CREATE PROCEDURE GetCustomerOrders(IN custID INT)
BEGIN
    SELECT OrderID, OrderDate
    FROM Orders
    WHERE CustomerID = custID;
END //
DELIMITER ;

-- CALL Procedure
CALL GetCustomerOrders(2302);

																						-- Trigger
																					
DELIMITER $$
CREATE TRIGGER trigger_before_Insert
BEFORE INSERT ON Customer
FOR EACH ROW 
BEGIN 
	IF NEW.CustomerCreditLimit < 0 THEN 
		SET NEW.CustomerCreditLimit = 0;
	END IF;
END $$

-- Cascade Delete Customer Orders?

CREATE TRIGGER DeleteCustomerOrders
AFTER DELETE ON Customer
FOR EACH ROW
DELETE FROM Orders WHERE CustomerID = OLD.CustomerID;

SHOW TRIGGERS;   																-- This will show all the triggers   
                                                        
-- Order & Sales KPIs
-- Total Sales Revenue?

SELECT SUM(OrderItemQuantity * PerUnitPrice) AS TotalRevenue
FROM OrderDetails;

-- Average Order Value?

 

-- Warehouse & Region KPIs 

-- Regional Sales Contribution?

SELECT r.RegionName, SUM(od.OrderItemQuantity * od.PerUnitPrice) AS RegionalSales
FROM Orders o
INNER JOIN Customer c ON o.CustomerID = c.CustomerID
INNER JOIN Region r ON c.RegionID = r.RegionID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY r.RegionName;

-- Product KPIs

-- Top Selling Products?

SELECT ProductID, SUM(OrderItemQuantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalSold DESC
LIMIT 5;




