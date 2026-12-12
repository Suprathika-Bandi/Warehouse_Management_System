# Warehouse Management System

A MySQL-based Warehouse Management System (WMS) for managing suppliers,
warehouses, products, inventory, purchase orders, and sales orders.

## Project Overview

This project uses a relational database to track products stored across
warehouses, monitor stock quantities, record purchases from suppliers,
and maintain sales information. It includes SQL queries and database
objects for common warehouse operations and reporting.

## Database Tables

  -----------------------------------------------------------------------
  Table                               Purpose
  ----------------------------------- -----------------------------------
  `Suppliers`                         Stores supplier details and contact
                                      information.

  `Warehouses`                        Stores warehouse names, locations,
                                      and capacity.

  `Products`                          Stores product details, categories,
                                      prices, and reorder levels.

  `Inventory`                         Tracks product quantities in each
                                      warehouse.

  `Purchase_Orders`                   Records purchase orders placed with
                                      suppliers.

  `Purchase_Order_Items`              Stores the products and quantities
                                      included in purchase orders.

  `Sales_Orders`                      Records product sales, quantities,
                                      dates, customers, and warehouses.
  -----------------------------------------------------------------------

## Features

-   Manage supplier, warehouse, and product information.
-   Track inventory quantities by product and warehouse.
-   Record purchase orders and their line items.
-   Record sales orders.
-   Retrieve and filter records using SQL `SELECT` queries.
-   Sort and summarize data using `ORDER BY`, aggregate functions, and
    `GROUP BY`.
-   Combine related data using SQL joins.
-   Identify products with low stock.
-   Generate inventory information through the `Inventory_Report` view.
-   Retrieve product stock using the `GetProductStock` stored procedure.
-   Automatically reduce stock after a sale using the
    `ReduceStockAfterSale` trigger.
-   Generate reports such as stock rankings, stock value by warehouse,
    total sales by product, and pending purchase orders.

## Technologies Used

-   **Database:** MySQL
-   **Language:** SQL

## Database Setup

1.  Install and start MySQL Server.
2.  Open a MySQL client, such as MySQL Workbench or the MySQL
    command-line client.
3.  Create or select the database in which you want to run the project.
4.  Open the project's SQL script containing the table definitions,
    relationships, sample data, view, stored procedure, trigger, and
    queries.
5.  Execute the SQL script in the intended order.
6.  Run the included `SELECT` queries to inspect the sample data and
    reports.

> **Note:** The database name and SQL script filename were not specified
> here. Use the names supplied with your project files.

## Main Database Relationships

-   One supplier can have many purchase orders.
-   One purchase order can contain many purchase-order items.
-   One product can appear in many purchase-order items.
-   One product can have inventory records in multiple warehouses.
-   One warehouse can store inventory records for multiple products.
-   Sales orders reference the product and warehouse associated with
    each sale.

## Example Reports and Queries

The project includes SQL queries for:

-   Listing and filtering products.
-   Finding products below their reorder level.
-   Viewing inventory details.
-   Ranking products by available stock.
-   Calculating stock value for each warehouse.
-   Calculating total sales for each product.
-   Listing pending purchase orders.

## Project Structure

``` text
Warehouse-Management-System/
├── README.md
├── <SQL script file>
└── <project report or other documentation>
```

Replace the placeholder names with the actual filenames used in your
project.

## Notes

-   Run the SQL script using a MySQL-compatible database server.
-   Create the view, stored procedure, and trigger in the database
    before using them.
-   The sample data can be used to test the queries and database
    operations.

## Author

Add your name and project details here.
