# Inventory_DB_Report

Inventory Management Database Project Documentation
Project Title - Inventory Management Database System using MySQL

Project Overview
The Inventory Management Database System is designed to manage and track inventory operations for a business. The system stores information related to customers, products, orders, employees, warehouses, and regions. It enables efficient inventory control, customer management, order processing, and reporting through SQL queries and database objects.
The project demonstrates various SQL concepts including CRUD operations, data cleaning, functions, filtering, sorting, aggregation, joins, subqueries, set operators, CTEs, window functions, and stored procedures. 
________________________________________
Objectives
•	Manage customer information. 
•	Track product inventory and profits. 
•	Monitor customer orders and order details. 
•	Manage warehouse and employee records. 
•	Generate business reports using SQL queries. 
•	Demonstrate advanced SQL concepts in a real-world scenario. 
________________________________________
Database Tables
1. Customer
Stores customer information such as:
•	Customer ID 
•	Customer Name 
•	Email 
•	Credit Limit 
•	Region ID 


2. Product
Stores product details:
•	Product ID 
•	Product Name 
•	Category 
•	Standard Cost 
•	List Price 
•	Profit 
3. Orders
Stores order information:
•	Order ID 
•	Customer ID 
•	Order Date 
4. Order Details
Stores order item details:
•	Order ID 
•	Product ID 
•	Quantity 
•	Unit Price 
5. Employee
Stores employee information:
•	Employee ID 
•	Employee Name 
•	Job Title 
•	Hire Date 
•	Warehouse ID 
6. Warehouse
Stores warehouse details:
•	Warehouse ID 
•	Warehouse Name 
•	Region ID 
7. Region
Stores geographical information:
•	Region ID 
•	Region Name 
•	Country 
•	State 
•	City 
•	Postal Code 
________________________________________
SQL Concepts Covered
1. ALTER TABLE Operations
Add Column
ALTER TABLE customer ADD Gender VARCHAR(10);
Drop Column
ALTER TABLE customer DROP COLUMN Gender;
These commands modify the table structure. 
________________________________________
2. CRUD Operations
Create/Insert
INSERT INTO Region VALUES (...);
Read
SELECT CustomerName, CustomerCreditLimit
FROM Customer;
Update
UPDATE Customer
SET CustomerCreditLimit = 6000
WHERE CustomerID = 2301;
Delete
DELETE FROM Region
WHERE RegionID = 401;
CRUD operations form the foundation of database management. 
________________________________________
3. Data Cleaning
Example:
DELETE FROM Customer
WHERE CustomerEmail IS NULL;
Removes invalid records from the database. 
________________________________________
4. String Functions
Functions used:
•	UPPER() 
•	LOWER() 
•	LENGTH() 
•	CONCAT() 
•	TRIM() 
Purpose:
•	Format text. 
•	Count characters. 
•	Remove unwanted spaces. 
•	Combine multiple columns. 
________________________________________
5. Date Functions
Examples:
DATEDIFF()
YEAR()
DAYNAME()
Used to:
•	Calculate days since an order. 
•	Extract year from date. 
•	Find orders placed on specific weekdays. 
________________________________________



6. Numeric Functions
Functions covered:
ROUND()
FLOOR()
CEIL()
ABS()
Applications:
•	Price rounding. 
•	Cost calculations. 
•	Profit analysis. 
________________________________________
7. Filtering and Sorting
Filtering
Operators used:
•	= 
•	BETWEEN 
•	IN 
•	LIKE 
•	AND 
•	OR 
Sorting
ORDER BY ASC
ORDER BY DESC
LIMIT
OFFSET
Used to retrieve specific records efficiently. 
________________________________________
8. Aggregation Functions
Functions:
SUM()
COUNT()
MIN()
MAX()
AVG()
Business Uses:
•	Total profit calculation. 
•	Product count analysis. 
•	Profit comparison. 
•	Category performance evaluation. 
________________________________________
9. GROUP BY and HAVING
Used to summarize data and filter aggregated results.
Example:
SELECT CategoryName,
       SUM(Profit)
FROM Product
GROUP BY CategoryName
HAVING SUM(Profit) > 10000;
Useful for management reporting. 
________________________________________
10. Joins
INNER JOIN
Matches records from both tables.
LEFT JOIN
Returns all records from the left table.
RIGHT JOIN
Returns all records from the right table.
Business Examples:
•	Customer orders. 
•	Warehouse employee counts. 
•	Region-wise customer reports. 
________________________________________




11. Subqueries
Used for advanced filtering.
Examples:
•	Customers with orders in 2017. 
•	Products with above-average profit. 
•	Top customer by credit limit. 
•	Orders larger than average quantity. 
________________________________________
12. Set Operators
Covered:
UNION
Combines results and removes duplicates.
UNION ALL
Combines results including duplicates.
INTERSECT
Returns common records.
EXCEPT
Returns records from one set but not another. 
________________________________________
13. Common Table Expressions (CTE)
Used to simplify complex queries.
Examples:
•	Clean Orders 
•	Customer Orders 
•	Warehouse Employee Summary 
•	Category Profit Analysis 
Benefits:
•	Better readability. 
•	Easier maintenance. 
•	Improved query organization. 
________________________________________
14. Window Functions
Covered Functions:
ROW_NUMBER()
Ranks rows sequentially.
RANK()
Assigns ranking with gaps.
DENSE_RANK()
Assigns ranking without gaps.
AVG() OVER()
Calculates running and grouped averages.
Business Applications:
•	Customer order ranking. 
•	Product profit ranking. 
•	Category-wise profit analysis. 
________________________________________
15. Stored Procedures
Procedure Without Parameter
CREATE PROCEDURE GetAllCustomer()
BEGIN
   SELECT * FROM Customer;
END;
Call:
CALL GetAllCustomer();
Procedure With Parameter
CREATE PROCEDURE GetCustomerOrders(IN custID INT)
BEGIN
   SELECT OrderID, OrderDate
   FROM Orders
   WHERE CustomerID = custID;
END;
Call:
CALL GetCustomerOrders(2302);
Stored procedures improve code reusability and security.
________________________________________
Business Benefits
1.	Centralized inventory management. 
2.	Improved order tracking. 
3.	Better customer relationship management. 
4.	Efficient warehouse monitoring. 
5.	Accurate profit and sales analysis. 
6.	Faster reporting and decision-making. 
7.	Reduced manual effort through SQL automation. 
________________________________________
Conclusion
The Inventory Management Database System successfully demonstrates the implementation of core and advanced SQL concepts in a real-world business scenario. The project covers database design, data manipulation, reporting, analysis, and automation through stored procedures. It provides valuable insights into inventory control, customer behaviour, product performance, and operational efficiency, making it a comprehensive SQL capstone project suitable for Data Analyst, Database Developer, and Business Intelligence roles.

