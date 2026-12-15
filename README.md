# E-Commerce Order & Inventory Analytics Database (MySQL)

A relational database management system designed in MySQL to model real-world retail operations, enforce strict data integrity (3NF), and execute business intelligence queries, window functions, stored procedures, and triggers.

## Project Structure
```
EcommerceOrderAnalytics_SQL/
├── README.md
├── 01_schema.sql
├── 02_seed_data.sql
├── 03_analytical_queries.sql
└── 04_procedures_triggers.sql
```

## How to Run
Execute the scripts sequentially in MySQL Workbench or the MySQL CLI:
1. `01_schema.sql` — Creates the `ecommerce_analytics` database, 5 normalized tables, constraints, and composite index.
2. `02_seed_data.sql` — Populates sample customers, products, orders, order items, and payment records.
3. `03_analytical_queries.sql` — Runs multi-table JOINs, CTEs, `DENSE_RANK()` window functions, subqueries, and running totals.
4. `04_procedures_triggers.sql` — Creates the `trg_deduct_stock_after_order` trigger and `GetCustomerOrderSummary` stored procedure.
