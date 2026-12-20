CREATE DATABASE Panda;
USE Panda;

CREATE TABLE cst(
     customer_id INT PRIMARY KEY,
    First_name VARCHAR(50),
    Last_name VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

INSERT INTO Cst
(Customer_ID, First_Name, Last_Name, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

SELECT * FROM Cst;
SELECT First_Name, Last_Name, Email FROM Cst;
SELECT * FROM Cst
ORDER BY RegistrationDate DESC;

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (customer_ID) REFERENCES Cst(customer_ID)
);

INSERT INTO Orders
(Order_ID, Customer_ID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

SELECT * FROM Orders;
SELECT Order_ID, Customer_ID, TotalAmount
FROM Orders;

SELECT * FROM Orders
WHERE TotalAmount > 150;

SELECT * FROM Orders
ORDER BY OrderDate ASC;

SELECT
    Cst.Customer_ID,
    Cst.First_Name,
    Cst.Last_Name,
    Orders.Order_ID,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Cst
INNER JOIN Orders ON Cst.Customer_ID = Orders.Customer_ID;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

SELECT * FROM Employees;

SELECT * FROM Cst
INNER JOIN Orders ON Cst.Customer_ID = Orders.Customer_ID;

SELECT * FROM Cst
LEFT JOIN Orders
ON Cst.Customer_ID = Orders.Customer_ID;

SELECT * FROM Cst
RIGHT JOIN Orders ON Cst.Customer_ID = Orders.Customer_ID;

SELECT *FROM Cst
LEFT JOIN Orders ON cst.Customer_ID = Orders.Customer_ID

UNION

SELECT * FROM Cst
RIGHT JOIN Orders ON cst.Customer_ID = Orders.Customer_ID;

SELECT * FROM Cst
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

SELECT * FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

SELECT OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;

SELECT OrderDate,
    DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

SELECT OrderDate,
    DATE_FORMAT(OrderDate, '%d-%m-%Y') AS NewDate
FROM Orders;

SELECT
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

SELECT
    REPLACE(First_Name, 'John', 'Jonathan') AS NewName
FROM Cst;

SELECT
    UPPER(Firstname) AS Firstname,
    LOWER(Lastname) AS Lastname
FROM Employees;

SELECT
    TRIM(Email) AS CleanEmail
FROM Cst;

SELECT Order_ID, TotalAmount,
    SUM(TotalAmount) OVER (
        ORDER BY Order_ID
    ) AS RunningTotal
FROM Orders;

SELECT Order_ID, TotalAmount,
    RANK() OVER (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;

SELECT Order_ID, TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

SELECT FirstName, Salary, CASE
        WHEN Salary > 55000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;


