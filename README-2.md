# Panda Database Project

## Project Overview

This beginner-level MySQL project creates a database named `Panda` and
demonstrates how to create tables, insert records, retrieve data, filter
and sort records, join tables, use subqueries, work with dates and
strings, and apply window functions and conditional logic.

## Database

``` sql
CREATE DATABASE Panda;
USE Panda;
```

## Tables

### 1. `Cst` --- Customers

Stores customer details.

  Column               Data type           Description
  -------------------- ------------------- -----------------------
  `Customer_ID`        INT (Primary Key)   Unique customer ID
  `First_Name`         VARCHAR(50)         Customer's first name
  `Last_Name`          VARCHAR(50)         Customer's last name
  `Email`              VARCHAR(100)        Customer email
  `RegistrationDate`   DATE                Registration date

Sample records: John Doe and Jane Smith.

### 2. `Orders` --- Customer Orders

Stores order details and connects each order to a customer.

  Column          Data type           Description
  --------------- ------------------- ------------------------------
  `Order_ID`      INT (Primary Key)   Unique order ID
  `Customer_ID`   INT (Foreign Key)   References `Cst.Customer_ID`
  `OrderDate`     DATE                Date of order
  `TotalAmount`   DECIMAL(10,2)       Total order amount

Sample records: order 101 for 150.50 and order 102 for 200.75.

### 3. `Employees` --- Employee Details

Stores employee information.

  Column         Data type           Description
  -------------- ------------------- -----------------------
  `EmployeeID`   INT (Primary Key)   Unique employee ID
  `FirstName`    VARCHAR(50)         Employee's first name
  `LastName`     VARCHAR(50)         Employee's last name
  `Department`   VARCHAR(50)         Employee department
  `HireDate`     DATE                Joining date
  `Salary`       DECIMAL(10,2)       Employee salary

Sample records: Mark Johnson (Sales) and Susan Lee (HR).

## SQL Topics Covered

1.  **Database and table creation** --- `CREATE DATABASE`, `USE`,
    `CREATE TABLE`.
2.  **Adding records** --- `INSERT INTO`.
3.  **Reading data** --- `SELECT`, `SELECT *`.
4.  **Filtering records** --- `WHERE`, comparison operators, and `IN`.
5.  **Sorting records** --- `ORDER BY` with `ASC` and `DESC`.
6.  **Joins** --- `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `UNION`.
7.  **Subqueries** --- nested queries using `AVG()`.
8.  **Date functions** --- `YEAR()`, `MONTH()`, `DATEDIFF()`,
    `CURDATE()`, and `DATE_FORMAT()`.
9.  **String functions** --- `CONCAT()`, `REPLACE()`, `UPPER()`,
    `LOWER()`, and `TRIM()`.
10. **Window functions** --- `SUM() OVER()` for a running total and
    `RANK() OVER()` for ranking.
11. **Conditional logic** --- `CASE WHEN` for discount and salary
    categories.

## How to Run

1.  Open MySQL Workbench or another MySQL client.
2.  Open the `PROJECT 2.sql` file.
3.  Execute the SQL statements in order, from top to bottom.
4.  Run the `SELECT` statements to view the results.

## Relationship Between Tables

-   One customer can have multiple orders.
-   `Orders.Customer_ID` is a foreign key referencing `Cst.Customer_ID`.
-   The `Employees` table is a separate table in this project.

## Notes

-   Run the database and table creation statements before inserting
    records.
-   The project uses sample data for practice.
-   The SQL file contains the actual queries and examples. This README
    describes the project and the topics demonstrated.
