# Smart Inventory Management System

An end-to-end inventory management database project built using MySQL 8 and MySQL Workbench

# Project Overview

The Smart Inventory Management System is designed to manage products, suppliers, warehouses, inventory levels, sales, and purchase orders.

The project demonstrates practical SQL Developer skills, including database design, stored procedures, functions, triggers, views, transactions, indexing, and SQL error handling.

## Technologies Used

- MySQL 8
- MySQL Workbench
- SQL

## Database Features

- **Database Design:** Relational tables, primary keys, foreign keys, constraints, and relationships.
- **Inventory Management:** Track stock levels across multiple warehouses.
- **Sales Management:** Record customer sales and update inventory.
- **Purchase Management:** Create purchase orders and track received quantities.
- **Stored Procedures:** Automate product, inventory, sales, and purchase operations.
- **Functions:** Calculate product profit and inventory value.
- **Views:** Generate product, sales, purchase, and low-stock reports.
- **Triggers:** Maintain inventory audit records and prevent negative stock.
- **Transactions:** Use COMMIT, ROLLBACK, and SAVEPOINT.
- **Advanced SQL:** Joins, subqueries, GROUP BY, HAVING, EXISTS, UNION, and indexes.
- **Error Handling:** Handle invalid operations and database constraint violations.

## Database Tables

The database includes tables for:

- Categories
- Suppliers
- Products
- Warehouses
- Inventory
- Sales
- Sales Details
- Purchase Orders
- Purchase Order Items
- Stock Transactions

Additional objects include views, stored procedures, functions, triggers, and an inventory audit table.

## Project Files

| File | Description |
|---|---|
| `smart_inventory_full_backup.sql` | Database backup containing exported database objects and data |
| `workbench_queries_backup.sql` | SQL queries and project practice scripts |

## How to Run the Project

1. Install MySQL 8 and MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL server.
3. Import or execute `smart_inventory_full_backup.sql`.
4. Select the `smart_inventory` database.
5. Run queries from `workbench_queries_backup.sql` to explore the project.

## Learning Outcomes

This project demonstrates practical knowledge of relational database development, SQL programming, inventory operations, transaction management, and database debugging.

## Author

Created as a hands-on SQL Developer learning project.
