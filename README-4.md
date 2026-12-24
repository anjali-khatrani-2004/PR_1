# E-commerce Management System

## Project Overview

This MySQL project manages an e-commerce database. It stores product
categories, products, customers, orders, order items, payments, and
shipping information. The SQL script also demonstrates data
manipulation, filtering, joins, aggregate functions, subqueries, date
and string functions, window functions, and conditional logic.

## Database

-   **Database name:** `ecommerce_management`
-   **SQL platform:** MySQL

## Database Tables

  -----------------------------------------------------------------------
  Table                               Purpose
  ----------------------------------- -----------------------------------
  `Categories`                        Stores product category IDs and
                                      names.

  `Products`                          Stores product details, category,
                                      price, stock, and added date.

  `Customers`                         Stores customer contact and
                                      registration details.

  `Orders`                            Stores customer orders, dates,
                                      amounts, and order statuses.

  `Order_Items`                       Connects orders with products and
                                      stores quantity and subtotal.

  `Payments`                          Stores payment dates, methods, and
                                      payment statuses.

  `Shipping`                          Stores shipping dates, delivery
                                      dates, and shipping statuses.
  -----------------------------------------------------------------------

## SQL Concepts Covered

### 1. Database and Table Operations

-   `CREATE DATABASE` and `USE`
-   `CREATE TABLE`
-   `PRIMARY KEY` and `FOREIGN KEY`
-   `INSERT`, `UPDATE`, and `DELETE`
-   `SHOW TABLES` and `SELECT`

### 2. Filtering and Sorting

-   `WHERE`
-   `IN` and `NOT EXISTS`
-   `<>`
-   `ORDER BY`
-   `LIMIT`
-   `DATE_SUB()` and `CURDATE()`

### 3. Joins

-   `INNER JOIN`
-   `LEFT JOIN`
-   `RIGHT JOIN`

These joins combine related information from customers, orders,
products, categories, order items, and shipping.

### 4. Aggregate Functions

-   `COUNT()`
-   `SUM()`
-   `AVG()`
-   `GROUP BY`
-   `HAVING`

### 5. Date and String Functions

-   `YEAR()`
-   `MONTH()`
-   `DATEDIFF()`
-   `DATE_FORMAT()`
-   `UPPER()`
-   `TRIM()`
-   `COALESCE()`

### 6. Advanced SQL

-   Subqueries
-   `CASE` expressions
-   `RANK()` window function
-   `SUM() OVER()` for cumulative totals
-   `COUNT() OVER()` for running totals

## How to Run the Project

1.  Open MySQL Workbench or another MySQL client.
2.  Open the `Prektical test.sql` file.
3.  Execute the script in order, starting with database creation.
4.  Run the `SELECT` queries to view the stored data and query results.

## Important Notes

-   The SQL script is a practical exercise and includes examples of
    several SQL topics.
-   Some query sections may need correction before the complete script
    runs successfully. In particular, check product IDs referenced in
    `Order_Items` against the IDs inserted into `Products`, and remove
    misplaced commas before `GROUP BY`, `THEN`, or `END` where present.
-   The initial `SELECT * FROM orders;` appears before the `Orders`
    table is created. Run it only after the table has been created.
-   Review the order-status filters in revenue and sales queries to
    ensure they match the intended business meaning.

## Learning Outcome

By completing this project, learners practise designing a relational
database and retrieving useful e-commerce information using basic,
intermediate, and advanced MySQL queries.
