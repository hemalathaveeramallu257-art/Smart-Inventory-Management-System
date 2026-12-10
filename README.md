# Smart Inventory Management System

An end-to-end inventory management database project built using **MySQL 8** and **MySQL Workbench**.

## Project Overview

The Smart Inventory Management System is designed to manage products, suppliers, warehouses, inventory levels, sales, and purchase orders.

This project demonstrates practical SQL Developer skills through database design, stored procedures, functions, triggers, views, transactions, indexing, and error handling.

## Technologies Used

- MySQL 8
- MySQL Workbench
- SQL

## Database Tables

The project includes the following tables:

1. categories
2. suppliers
3. products
4. warehouses
5. inventory
6. sales
7. sales_details
8. purchase_orders
9. purchase_order_items
10. stock_transactions
11. inventory_audit

## Key SQL Features

- Database and relational table design
- Primary keys and foreign keys
- Constraints and data validation
- INNER JOIN, LEFT JOIN, and RIGHT JOIN
- Subqueries and correlated subqueries
- GROUP BY, HAVING, and aggregate functions
- UNION and UNION ALL
- Indexing and query optimization concepts
- Transactions using COMMIT, ROLLBACK, and SAVEPOINT

## Stored Procedures

- sp_add_product
- sp_add_inventory_stock
- sp_reduce_inventory_stock
- sp_process_sale
- sp_create_purchase_order
- sp_receive_purchase

## Functions

- fn_calculate_profit
- fn_inventory_value

## Views

- vw_product_details
- vw_current_stock
- vw_sales_report
- vw_purchase_order_report
- vw_low_stock_alert

## Triggers

- trg_inventory_update
- trg_prevent_negative_stock

## Business Scenarios Covered

- Adding new products
- Managing stock across warehouses
- Processing customer sales
- Creating purchase orders
- Receiving purchased stock
- Tracking inventory movements
- Identifying low-stock products
- Auditing inventory changes
- Handling SQL errors and exceptions

## Project Files

- `smart_inventory_full_backup.sql` – Database structure and data backup.
- `workbench_queries_backup.sql` – SQL queries and practice scripts.

## How to Run the Project

1. Install MySQL 8 and MySQL Workbench.
2. Download or clone this repository.
3. Open `smart_inventory_full_backup.sql` in MySQL Workbench.
4. Execute the SQL script to restore the database.
5. Open `workbench_queries_backup.sql` to explore the SQL queries.
6. Run the queries and explore the database objects.

## Skills Demonstrated

- SQL Development
- Relational Database Design
- Stored Procedure Development
- Functions and Triggers
- Transaction Management
- SQL Debugging and Error Handling
- Data Integrity and Inventory Reconciliation

---

**Project:** Smart Inventory Management System  
**Database:** MySQL 8  
**Role Focus:** SQL Developer
