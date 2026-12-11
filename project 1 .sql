

-- PROJECT: DATA DIGGER

CREATE DATABASE Rw;
USE Rw;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(150)
);

INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Surat'),
(2, 'Rahul', 'rahul@gmail.com', 'Mumbai'),
(3, 'Priya', 'priya@gmail.com', 'Delhi'),
(4, 'Amit', 'amit@gmail.com', 'Pune'),
(5, 'Neha', 'neha@gmail.com', 'Ahmedabad');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Vadodara'
WHERE CustomerID = 1;

SELECT * FROM Customers
WHERE Name = 'Alice';


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
    ON DELETE CASCADE
);

INSERT INTO Orders VALUES
(101, 1, CURDATE(), 2500),
(102, 2, CURDATE() - INTERVAL 5 DAY, 3500),
(103, 3, CURDATE() - INTERVAL 10 DAY, 1500),
(104, 1, CURDATE() - INTERVAL 15 DAY, 4500),
(105, 4, CURDATE() - INTERVAL 40 DAY, 2000);

SELECT * FROM Orders;
SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 3000
WHERE OrderID = 101;

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
AND OrderDate <= CURDATE();

SELECT MAX(TotalAmount) AS Highest_Amount
FROM Orders;

SELECT MIN(TotalAmount) AS Lowest_Amount
FROM Orders;

SELECT AVG(TotalAmount) AS Average_Amount
FROM Orders;


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products VALUES
(201, 'Laptop', 45000, 10),
(202, 'Mobile', 15000, 20),
(203, 'Headphones', 1500, 30),
(204, 'Keyboard', 800, 15),
(205, 'Mouse', 500, 0);

SELECT * FROM Products;

SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 48000
WHERE ProductID = 201;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS Highest_Price
FROM Products;

SELECT MIN(Price) AS Lowest_Price
FROM Products;


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
    ON DELETE CASCADE,

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails VALUES
(301, 101, 201, 1, 45000),
(302, 101, 203, 2, 3000),
(303, 102, 202, 1, 15000),
(304, 103, 204, 2, 1600),
(305, 104, 203, 3, 4500),
(306, 105, 202, 1, 15000);

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails
WHERE OrderID = 101;

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS Total_Quantity
FROM OrderDetails od
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;

SELECT ProductID, COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 203
GROUP BY ProductID;

SELECT
    c.Name,
    o.OrderID,
    p.ProductName,
    od.Quantity,
    od.SubTotal,
    o.OrderDate
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID;


