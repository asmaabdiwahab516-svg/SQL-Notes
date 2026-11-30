DROP database retailstore1;

CREATE DATABASE retailstore1;

USE  retailstore1;

CREATE TABLE  Customers(
	CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
	Email VARCHAR(70) UNIQUE NOT NULL,
	Phone VARCHAR(15)
);

ALTER TABLE Customers
MODIFY CustomerID INT NOT NULL AUTO_INCREMENT;

INSERT INTO Customers (FirstName, LastName, Email, Phone)
VALUES
('Brian',   'Otieno',    'brian.otieno@email.com',     '0712345678'),
('Akinyi',  'Wanjiku',   'akinyi.wanjiku@email.com',   '0723456789'),
('Kevin',   'Mwangi',    'kevin.mwangi@email.com',    '0734567890'),
('Faith',   'Akinyi',    'faith.akinyi@email.com',    '0745678901'),
('Dennis',  'Omondi',    'dennis.omondi@email.com',   '0756789012'),
('Sharon',  'Chebet',    'sharon.chebet@email.com',   '0767890123'),
('Peter',   'Kiptoo',    'peter.kiptoo@email.com',    '0778901234'),
('Mercy',   'Njeri',     'mercy.njeri@email.com',     '0789012345'),
('Samuel',  'Wekesa',    'samuel.wekesa@email.com',   '0790123456'),
('Cynthia', 'Mutheu',    'cynthia.mutheu@email.com',  '0701234567');

SELECT * FROM Customers;

# Making changes to the structure
ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

DESCRIBE Customers;

ALTER TABLE Customers
ADD Status VARCHAR(20) DEFAULT 'Active';

ALTER TABLE Customers
DROP COLUMN Status;

CREATE TABLE Products(
	ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
	Category VARCHAR(50) NOT NULL,
	Price DECIMAL (10, 2) CHECK (Price >= 0),
	Stock INT NOT NULL CHECK (Stock >= 0)
);

INSERT INTO Products(ProductID, ProductName, Category, Price, Stock)
VALUES
(1, 'Laptop',        'Electronics', 1189.99, 8),
(2, 'Smartphone',    'Electronics', 799.50, 30),
(3, 'Headphones',    'Accessories', 145.75, 45),
(4, 'Desk Chair',    'Furniture',   215.20, 12),
(5, 'Notebook',      'Stationery',  3.25,   120),
(6, 'Pen',           'Stationery',  1.15,   600),
(7, 'Backpack',      'Accessories', 62.40,  35),
(8, 'Monitor',       'Electronics', 310.99, 18),
(9, 'Coffee Mug',    'Kitchen',     11.80,  80),
(10,'Table Lamp',    'Furniture',   47.25,  25),
(11,'Dish Washer',   'Kitchen',     220.00, 15);

SELECT * FROM Products;

ALTER TABLE Products
MODIFY ProductID INT auto_increment;

ALTER TABLE Products
ADD CreatedAT DATETIME NOT NULL DEFAULT current_timestamp;

DESCRIBE Products;

CREATE TABLE Orders(
	OrderID INT PRIMARY KEY auto_increment,
    CustomerID INT NOT NULL,
	OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	Status VARCHAR(20) DEFAULT 'Pending',
	
    FOREIGN KEY (CustomerID)
		REFERENCES Customers(CustomerID)
        ON DELETE CASCADE
);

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

SELECT * FROM Orders;

CREATE TABLE OrderDetails (
	OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
	OrderID INT NOT NULL,
	ProductID INT NOT NULL,	
	Quantity INT NOT NULL CHECK (Quantity > 0),
	UnitPrice DECIMAL(10, 2) NOT NULL CHECK (UnitPrice >= 0 ),
	
    FOREIGN KEY (OrderID)
		REFERENCES Orders(OrderID)
        ON DELETE CASCADE,
        
	FOREIGN KEY (ProductID)
		REFERENCES Products(ProductID)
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


SELECT * FROM OrderDetails;

# Selecting specific columns
# only the names and the emails

SELECT FirstName, LastName, Email FROM Customers;