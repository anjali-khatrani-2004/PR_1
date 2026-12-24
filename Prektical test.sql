
CREATE DATABASE ecommerce_management;
USE ecommerce_management;

SELECT * FROM orders;


CREATE TABLE Categories (
category_id INT PRIMARY KEY,
category_name VARCHAR(50)
);

INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Accessories'),
(4,'Home Appliances');

CREATE TABLE Products (
product_id INT PRIMARY KEY,
name VARCHAR(100),
category_id INT,
price DECIMAL(10,2),
stock_quantity INT,
added_date DATE,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

INSERT INTO Products VALUES
(01,'Laptop',1,50000,100,'2026-01-10'),
(02,'Mobile',1,20000,150,'2026-02-10'),
(03,'Shirt',2,1500,300,'2026-03-10'),
(04,'Shoes',2,2500,200,'2026-04-10'),
(05,'Watch',3,3000,100,'2026-05-10'),
(06,'Mixer',4,4000,80,'2026-06-10');

CREATE TABLE Customers (
customer_id INT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
phone_number VARCHAR(15),
address VARCHAR(200),
registration_date DATE
);

INSERT INTO Customers VALUES
(1,'Rahul','rahul@gmail.com','9876543210','Surat','2023-01-10'),
(2,'Priya','priya@gmail.com','9876543211','Mumbai','2024-02-15'),
(3,'Amit',NULL,'9876543212','Delhi','2025-03-20'),
(4,'Neha','neha@gmail.com','9876543213','Pune','2022-05-10'),
(5,'Karan','karan@gmail.com','9876543214','Surat','2025-06-12');

CREATE TABLE Orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
total_amount DECIMAL(10,2),
status VARCHAR(20),
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Orders VALUES
(201,1,'2026-07-01',50000,'Delivered'),
(202,2,'2026-08-05',20000,'Pending'),
(203,1,'2026-09-10',1500,'Delivered'),
(204,3,'2026-10-01',3000,'Cancelled'),
(205,4,'2026-11-15',2500,'Shipped'),
(206,2,'2026-12-01',4000,'Delivered');

CREATE TABLE Order_Items (
order_item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
subtotal DECIMAL(10,2),
FOREIGN KEY (order_id) REFERENCES Orders(order_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Order_Items VALUES
(1,201,101,1,50000),
(2,202,102,1,20000),
(3,203,103,1,1500),
(4,204,105,1,3000),
(5,205,104,1,2500),
(6,206,106,1,4000);

CREATE TABLE Payments (
payment_id INT PRIMARY KEY,
order_id INT,
payment_date DATE,
payment_method VARCHAR(30),
payment_status VARCHAR(20),
FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payments VALUES
(301,201,'2026-07-01','UPI','Paid'),
(302,202,'2026-08-05','Credit Card','Paid'),
(303,203,'2026-09-10','PayPal','Paid'),
(304,204,'2026-10-01','UPI','Failed'),
(305,205,'2026-11-15','Credit Card','Pending'),
(306,206,'2026-12-01','UPI','Paid');

CREATE TABLE Shipping (
shipping_id INT PRIMARY KEY,
order_id INT,
shipping_date DATE,
delivery_date DATE,
shipping_status VARCHAR(30),
FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Shipping VALUES
(401,201,'2026-07-02','2026-07-05','Delivered'),
(402,202,'2026-08-06',NULL,'In Transit'),
(403,203,'2026-09-11','2026-09-14','Delivered'),
(404,205,'2026-11-16',NULL,'Dispatched');

SHOW TABLES;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;

INSERT INTO Products VALUES
(107,'Keyboard',1,1200,50,'2026-12-20');

UPDATE Products
SET stock_quantity = stock_quantity - 2
WHERE product_id = 101;

DELETE FROM Order_Items
WHERE order_id IN (
SELECT order_id FROM Orders
WHERE status = 'Cancelled'
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

SELECT * FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

SELECT * FROM Products
ORDER BY price DESC LIMIT 5;

SELECT c.name, COUNT(o.order_id) AS Total_Orders
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 3;

SELECT * FROM Products
WHERE stock_quantity <> 0;

SELECT * FROM Customers
WHERE YEAR(registration_date) > 2022;

SELECT * FROM Products
ORDER BY price DESC;

SELECT c.name, COUNT(o.order_id) AS Total_Orders
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

SELECT c.category_name, SUM(oi.subtotal) AS Total_Revenue
FROM Categories c
INNER JOIN Products p ON c.category_id = p.category_id
INNER JOIN Order_Items oi ON p.product_id = oi.product_id
INNER JOIN Orders o ON oi.order_id = o.order_id
WHERE o.status = 'Cancelled',
GROUP BY c.category_id, c.category_name;

SELECT SUM(total_amount) AS Total_Revenue
FROM Orders
WHERE status = 'Cancelled';

SELECT p.name, SUM(oi.quantity) AS Total_Sold
FROM Products p
INNER JOIN Order_Items oi ON p.product_id = oi.product_id
INNER JOIN Orders o ON oi.order_id = o.order_id
WHERE o.status = 'Cancelled'
GROUP BY p.product_id, p.name
ORDER BY Total_Sold DESC LIMIT 1;

SELECT AVG(total_amount) AS Average_Order_Value
FROM Orders
WHERE status ='Cancelled';

SELECT c.name, o.order_id
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id;

SELECT p.name, c.category_name
FROM Products p
INNER JOIN Categories c ON p.category_id = c.category_id;

SELECT o.order_id, c.name, o.total_amount
FROM Orders o
LEFT JOIN Customers c ON o.customer_id = c.customer_id;

SELECT o.order_id, s.shipping_status
FROM Shipping s
RIGHT JOIN Orders o ON s.order_id = o.order_id
WHERE s.shipping_id IS NULL;

SELECT c.customer_id, c.name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT * FROM Orders
WHERE customer_id IN (
SELECT customer_id FROM Customers
WHERE YEAR(registration_date) > 2022
);

SELECT c.name, SUM(o.total_amount) AS Total_Spending
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Cancelled',
GROUP BY c.customer_id, c.name
ORDER BY Total_Spending DESC LIMIT 1;

SELECT * FROM Products p
WHERE NOT EXISTS (
SELECT 1 FROM Order_Items oi
WHERE oi.product_id = p.product_id
);

SELECT MONTH(order_date) AS Order_Month,
COUNT(*) AS Total_Orders
FROM Orders
GROUP BY MONTH(order_date);

SELECT shipping_id,
DATEDIFF(delivery_date, shipping_date) AS Delivery_Days
FROM Shipping;

SELECT order_id,
DATE_FORMAT(order_date,'%d-%m-%Y') AS Formatted_Date
FROM Orders;

SELECT UPPER(name) AS Capital_Name
FROM Products;

SELECT TRIM(name) AS Clean_Name
FROM Customers;

SELECT name, COALESCE(email,'Not Provided') AS Customer_Email
FROM Customers;

SELECT name, Total_Spending,
RANK() OVER (ORDER BY Total_Spending DESC) AS Customer_Rank
FROM (
SELECT c.customer_id, c.name,
SUM(o.total_amount) AS Total_Spending
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status ='Cancelled',
GROUP BY c.customer_id, c.name
) AS Customer_Sales;

SELECT DATE_FORMAT(order_date,'%Y-%m') AS Sales_Month,
SUM(total_amount) AS Monthly_Revenue,
SUM(SUM(total_amount)) OVER (
ORDER BY DATE_FORMAT(order_date,'%Y-%m')
) AS Cumulative_Revenue
FROM Orders
WHERE status = 'Cancelled',
GROUP BY DATE_FORMAT(order_date,'%Y-%m');

SELECT order_id, order_date,
COUNT(*) OVER (ORDER BY order_date, order_id) AS Running_Total
FROM Orders;

SELECT c.name,
SUM(CASE WHEN o.status = 'Cancelled',
THEN o.total_amount ELSE 0 END) AS Total_Spending,
CASE
WHEN SUM(CASE WHEN o.status ='Cancelled'
THEN o.total_amount ELSE 0 END) > 50000 THEN 'Gold'
WHEN SUM(CASE WHEN o.status <> 'Cancelled'
THEN o.total_amount ELSE 0 END) >= 20000 THEN 'Silver'
ELSE 'Bronze',
END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

SELECT p.name,
COALESCE(SUM(CASE WHEN o.status = 'Cancelled',
THEN oi.quantity ELSE 0 END),0) AS Total_Sold,
CASE
WHEN COALESCE(SUM(CASE WHEN o.status = 'Cancelled',
THEN oi.quantity ELSE 0 END),0) > 500
THEN 'Best Seller',
WHEN COALESCE(SUM(CASE WHEN o.status = 'Cancelled',
THEN oi.quantity ELSE 0 END),0) >= 200
THEN 'Popular',
ELSE 'Regular',
END AS Product_Status
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id,
LEFT JOIN Orders o ON oi.order_id = o.order_id,
GROUP BY p.product_id, p.name;
