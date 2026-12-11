[README.md](https://github.com/user-attachments/files/36198564/README.md)
# Data Digger -- MySQL Project

## Project Overview

**Data Digger** is a beginner-friendly MySQL database project for
managing customers, orders, products, and order details. It demonstrates
database creation, table relationships, data insertion, updates,
filtering, aggregate functions, sorting, and multi-table joins.

## Database

-   **Database name:** `Rw`

## Tables

  -----------------------------------------------------------------------
  Table                   Purpose                 Primary Key
  ----------------------- ----------------------- -----------------------
  `Customers`             Stores customer names,  `CustomerID`
                          email addresses, and    
                          locations.              

  `Orders`                Stores customer orders, `OrderID`
                          dates, and total        
                          amounts.                

  `Products`              Stores product names,   `ProductID`
                          prices, and stock       
                          quantities.             

  `OrderDetails`          Stores products and     `OrderDetailID`
                          quantities included in  
                          each order.             
  -----------------------------------------------------------------------

## Relationships

-   `Orders.CustomerID` references `Customers.CustomerID`.
-   `OrderDetails.OrderID` references `Orders.OrderID`.
-   `OrderDetails.ProductID` references `Products.ProductID`.
-   The customer-to-orders and orders-to-order-details relationships use
    `ON DELETE CASCADE` as defined in the SQL script.

## Features Demonstrated

-   Creating and selecting a database with `CREATE DATABASE` and `USE`.
-   Creating tables with `CREATE TABLE`.
-   Defining primary keys and foreign keys.
-   Inserting sample records with `INSERT INTO`.
-   Displaying records with `SELECT`.
-   Updating records with `UPDATE`.
-   Filtering records using `WHERE` and `BETWEEN`.
-   Filtering dates using `CURDATE()` and `INTERVAL`.
-   Sorting results with `ORDER BY`.
-   Finding highest, lowest, average, and total values using `MAX()`,
    `MIN()`, `AVG()`, and `SUM()`.
-   Counting records using `COUNT()`.
-   Combining related tables using `JOIN`.
-   Grouping and ranking results using `GROUP BY`, `ORDER BY`, and
    `LIMIT`.

## How to Run

1.  Open **MySQL Workbench** or another MySQL client.
2.  Open the supplied `project 1 .sql` script.
3.  Execute the script from top to bottom.
4.  The script creates the `Rw` database and its four tables, then
    inserts sample data and runs example queries.
5.  Review the result grids produced by the `SELECT` statements.

## Sample Analysis Included

-   Customer details and a customer's orders.
-   Orders placed within the last 30 days.
-   Highest, lowest, and average order amounts.
-   Products ordered by price.
-   Products within a specified price range.
-   Total revenue from order details.
-   The three products with the highest total quantity sold.
-   How many times a selected product appears in order details.
-   A combined report showing customer, order, product, quantity,
    subtotal, and order date.

## Notes

-   The script uses `CURDATE()` and date intervals, so date-based
    results change according to the day the script is executed.
-   The sample data is for learning and demonstration.
-   Run the script in order because the tables have foreign-key
    dependencies.
