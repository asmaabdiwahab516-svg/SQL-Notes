DROP database retailstore;

CREATE DATABASE retailstore;

USE retailstore;

CREATE TABLE Customers(
	CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL, 
    LastName VARCHAR(50) NOT NULL, 
    Email VARCHAR(50) UNIQUE NOT NULL, 
    Phone VARCHAR(50) NOT NULL
);

ALTER TABLE Customers
MODIFY CustomerID INT NOT NULL AUTO_INCREMENT;

INSERT INTO Customers (FirstName, LastName, Email, Phone)
	VALUES
    ('Brian', 'Otieno', 'brian.otieno@email.com', '0712345678'),
	('Akinyi',  'Wanjiku', 'akinyi.wanjiku@email.com', '0723456789'),
	('Kevin',   'Mwangi',  'kevin.mwangi@email.com', '0734567890'),
	('Faith',   'Akinyi', 'faith.akinyi@email.com', '0745678901'),
	('Dennis',  'Omondi',  'dennis.omondi@email.com', '0756789012'),
	('Sharon',  'Chebet',  'sharon.chebet@email.com', '0767890123'),
	('Peter',   'Kiptoo',  'peter.kiptoo@email.com', '0778901234'),
	('Mercy',   'Njeri',   'mercy.njeri@email.com', '0789012345'),
	('Samuel',  'Wekesa',  'samuel.wekesa@email.com', '0790123456'),
	('Cynthia', 'Mutheu',  'cynthia.mutheu@email.com', '0701234567');
    
SELECT * FROM Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL (10, 2) CHECK (Price >= 0),
    Stock INT NOT NULL Check (Stock >= 0)
);

ALTER TABLE Products
MODIFY ProductID INT NOT NULL AUTO_INCREMENT;

INSERT INTO Products (ProductName, Category, Price, Stock)
VALUES
('Laptop', 'Electronics', 1189.99, 8),
('Smartphone', 'Electronics', 799.50, 30),
('Headphones', 'Accessories', 145.75, 45),
('Desk Chair', 'Furniture',   215.20, 12),
('Notebook', 'Stationery',  3.25,   120),
('Pen', 'Stationery',  1.15,   600),
('Backpack', 'Accessories', 62.40,  35),
('Monitor', 'Electronics', 310.99, 18),
('Coffee Mug', 'Kitchen', 11.80,  80),
('Table Lamp', 'Furniture', 47.25,  25),
('Dish Washer','Kitchen',  220.00, 15);

SELECT * FROM Products;

CREATE TABLE Orders(
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) DEFAULT 'Pending',
    
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
    ON DELETE CASCADE
);

SELECT * FROM Orders;

INSERT INTO Orders(CustomerID, Status)
VALUES
(2, 'Shipped'),
(3, 'Completed'),
(1, 'Completed'),
(5, 'Pending'),
(6, 'Cancelled'),
(7, 'Shipped'),
(8, 'Completed'),
(9, 'Pending'),
(10, 'Completed');

# Insert more orders with different dates
INSERT INTO Orders (CustomerID, OrderDate, Status)
VALUES
(1, '2026-01-05 09:30:00', 'Completed'),
(2, '2026-01-15 14:20:00', 'Shipped'),
(3, '2026-02-03 10:15:00', 'Completed'),
(4, '2026-02-18 16:45:00', 'Pending'),
(5, '2026-03-10 11:00:00', 'Completed'),
(6, '2026-03-22 13:30:00', 'Cancelled'),
(7, '2026-04-08 08:45:00', 'Shipped'),
(8, '2026-04-19 15:10:00', 'Completed'),
(9, '2026-05-12 12:00:00', 'Pending'),
(10, '2026-05-25 17:20:00', 'Completed'),
(1, '2026-06-05 10:30:00', 'Shipped');

CREATE TABLE OrderDetails (
	OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
	ProductID INT NOT NULL,
	Quantity INT NOT NULL CHECK (Quantity > 0),
	UnitPrice DECIMAL(10, 2) NOT NULL CHECK (UnitPrice >= 0),
  
	FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
    ON DELETE CASCADE,
    
	FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
    ON DELETE CASCADE
);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
-- Order 1 HIgh value orders
(1, 1, 1, 1189.99),
(1, 7, 1, 62.40),
(1, 3, 2, 145.75),

-- Order 2 (electronics bundle - slight discount)
(2, 2, 1, 780.00),
(2, 8, 1, 295.00),

-- Order 3 (bulk stationery - realistic office/student purchase)
(3, 5, 20, 3.00),
(3, 6, 50, 1.00),

-- Order 4 (furniture combo)
(4, 4, 1, 210.00),
(4, 10, 1, 45.00),

-- Order 5 (small household purchase)
(5, 9, 4, 10.50),
(5, 5, 6, 3.25),

-- Order 6 (bulk pens - typical Kenyan office/school buying)
(6, 6, 100, 1.00),

-- Order 7 (accessories focused)
(7, 7, 2, 60.00),
(7, 3, 1, 145.75),

-- Order 8 (premium electronics order)
(8, 1, 1, 1150.00),
(8, 8, 1, 300.00),

-- Order 9 (very small budget order)
(9, 9, 2, 11.80);

# Insert corresponding order details
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
-- Order 10: Customer 1
(10, 2, 1, 799.50),
(10, 3, 2, 145.75),

-- Order 11: Customer 2
(11, 5, 10, 3.25),
(11, 6, 20, 1.15),

-- Order 12: Customer 3
(12, 1, 1, 1189.99),
(12, 8, 2, 310.99),

-- Order 13: Customer 4
(13, 9, 3, 11.80),
(13, 10, 1, 47.25),

-- Order 14: Customer 5
(14, 4, 2, 215.20),
(14, 7, 1, 62.40),

-- Order 15: Customer 6
(15, 6, 50, 1.15),

-- Order 16: Customer 7
(16, 1, 1, 1189.99),
(16, 3, 1, 145.75),

-- Order 17: Customer 8
(17, 2, 2, 799.50),
(17, 8, 1, 310.99),

-- Order 18: Customer 9
(18, 5, 15, 3.25),
(18, 6, 30, 1.15),

-- Order 19: Customer 10
(19, 4, 1, 215.20),
(19, 10, 2, 47.25),

-- Order 20: Customer 1
(20, 1, 1, 1189.99),
(20, 7, 2, 62.40);

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;

SELECT FirstName, LastName FROM Customers;

SELECT * FROM Customers
WHERE Email = 'brian.otieno@email.com';

# Find the products that cost more than 150
SELECT * FROM Products
WHERE Price > 150;

# Show the products that cost more than 500 and the stock is less than 20
SELECT * FROM Products
WHERE Price > 500 AND  Stock < 20;

# Show the products in the electronics category and cost more than 500 or the stock is less than 20
SELECT * FROM Products
WHERE (Category = 'Electronics' AND Price > 500)  OR Stock < 20;

# Order BY CLAUSE
-- Sorting the products by the price
SELECT * FROM Products
ORDER BY Price ASC;

# Limiting the rows
-- Show the most expensive products
SELECT * FROM Products
ORDER BY Price DESC
LIMIT 2;

# Using DISTINCT
-- List all the unique product categories
SELECT DISTINCT Category FROM Products;

# Using Update 
UPDATE Customers
SET Phone = '0720000000'
WHERE CustomerID = 1;

SELECT * FROM Customers
WHERE CustomerID = 1;

# We want to increase the price of all electronics by 10%
UPDATE Products
SET Price = Price * 1.10
WHERE Category = 'Electronics';

# Temporaririly disable safe mode
SET SQL_SAFE_UPDATES = 1;

SELECT * FROM Products;

# SQL Aggregate Functions
-- Total Number of Customers 
SELECT COUNT(*) AS TotalCustomers FROM Customers;

SELECT * FROM OrderDetails;

# Total value of all the orders
SELECT SUM(Quantity * UnitPrice) AS TotalSales FROM OrderDetails;

SELECT * FROM Products;
# Average price of the products
SELECT AVG(Price) AS AveragePrice FROM Products;

# Find the cheapest product and the most expensive product
SELECT MIN(Price) AS CheapestPrice, MAX(Price) AS MostExpensiveProduct
FROM Products;

SELECT * FROM Orders;

# Using Joins
# Inner Join
-- Let's find all orders along with the customers
SELECT
	c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.Status
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

# Orders + OrderDetails
# Retrieve OrderID, OrderDate, ProductID, Quantity, UnitPrice

# Full Sales view (Orders + Products)
# Retrieve OrderID, ProductName, Category, Quantity, UnitPrice, SubTotal 

SELECT * FROM Customers;
INSERT INTO Customers (FirstName, LastName, Email, Phone)
	VALUES
    ('Melody', 'Bonareri', 'melody.bonareri@email.com', '0710345678'),
	('Mark',  'Mwangi', 'mark.mwangi@email.com', '0723456769');
    
# Combine Products and OrderDetails
# Retrieve ProductID, ProductName, Quantity

# Using Group BY

# Counting records in each group
SELECT Category,
	COUNT(*) AS TotalProducts
FROM Products
GROUP BY Category;

# Calculate the total stock per category
SELECT Category,
	SUM(Stock) AS TotalStock
FROM Products
GROUP BY Category;

# getting the avg price 
SELECT Category,
	AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;


# Identify product categories having more than 2 products
SELECT Category,
	COUNT(*) AS TotalProducts
FROM Products
GROUP BY Category
HAVING COUNT(*) > 2;

# Calculate the avg product price for each category , but we only want to consider products whose prices are above 1000
# Using WHERE - filter the individual products before calculating the average
SELECT
	Category,
	AVG(Price) AS AveragePrice
FROM products
WHERE Price > 1000
GROUP BY Category;

# Display only categories whose average product price is above 1000
# Using Having- filtering based on the aggregated rersults
SELECT 
	Category,
	AVG(Price) AS AveragePrice
FROM products
GROUP BY Category
HAVING AVG(Price) > 500;
	
# Using CASE WHEN
-- Classify:
-- 1. Products with fewer than 10 units as 'Low Stock'
-- 2. Products with between 10 and 50 units as 'Moderate Stock'
-- 3. Products with more than 50 units as 'Sufficient Stock'

SELECT 
	ProductName, Stock,
    CASE
		WHEN Stock < 10 THEN 'Low Stock'
        WHEN Stock <= 50 THEN 'Moderate Stock'
        ELSE 'Sufficient Stock'
	END AS StockStatus
FROM Products;


# Classify: the category products based on the prices
-- Below 100 : budget
-- Between 100 and 500: Standard
-- Between 500 and 1000: Premium
-- Above 1000 : Luxury

# Identify products are both expensive and have a low stock 
SELECT 
	ProductName, Price, Stock,
    CASE
		WHEN Price > 1000 AND Stock < 10
			THEN 'High Priority Restock'
		ELSE 'Normal'
	END AS InventoryAlert
FROM Products;

# Using CASE WHEN WITH Aggregate Functions
-- We want to know how many products are classified as low stock stock and suffficient stock
SELECT 
	COUNT(
		CASE
			WHEN Stock < 10 THEN 1
        END
    ) AS LowStockProducts,
    
    COUNT(
       CASE
		  WHEN Stock >= 10 THEN 1
		END 
    ) AS OtherProducts
FROM products;      


# Using CASE WHEN With JOINS 
-- We want to retrieve customer orders and classify each order according to its status
SELECT 
		c.CustomerID,
        c.FirstName,
        c.LastName,
        o.OrderID,
        o.Status,
        CASE
			WHEN o.Status = 'Completed' THEN 'Successfully Processed'
            WHEN o.Status = 'Pending' THEN 'Awaiting Processing'
            WHEN o.Status = 'Cancelled' THEN 'Not Processed'
			ELSE 'Other Status'
        END AS OrderCategory
FROM Customers AS c
JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

# Using combined Queries
-- Identify customers who have spent more than 1000 and sort the results from highest spender to the lowest
SELECT 
	c.CustomerID,
    c.FirstName,
    c.LastName,
	SUM(od.Quantity * od.UnitPrice) AS TotalSpent
FROM Customers AS c
JOIN Orders AS o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails AS od
ON o.OrderID = od.OrderID
GROUP BY 
	c.CustomerID,
    c.FirstName,
    c.LastName
HAVING SUM(od.Quantity * od.UnitPrice) > 1000
ORDER BY TotalSpent DESC;

# Combining CASE WHEN With Aggregate Functions
-- View distribution of products according to their stock levels
-- Classify:
-- 1. Products with fewer than 10 units as 'Low Stock'
-- 2. Products with between 10 and 50 units as 'Moderate Stock'
-- 3. Products with more than 50 units as 'Sufficient Stock'
# We want to know how many products fall in each category
	
# Using CTEs
-- Retrieve all products with a stock level greater than 20
WITH AvailableProducts AS(
SELECT 
	ProductName, Stock
    FROM Products
    WHERE Stock > 50
)
SELECT * FROM AvailableProducts;

-- Identify how many orders each customer placed
WITH CustomerOrders AS (
SELECT 
	CustomerID,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID)
SELECT * FROM CustomerOrders;
