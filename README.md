# SQL Analysis of a Shop Database

## Project overview
This beginner-friendly SQL project models a small retail shop and analyses its customers, products, orders, order items and payments. It demonstrates relational database design, joins, aggregation, filtering, sorting, subqueries and business reporting.

## Tools
- SQLite 3 (recommended for quick execution) or MySQL 8+
- DB Browser for SQLite / MySQL Workbench
- Git and GitHub (for version control and sharing)

## Folder structure
```text
Shop-Database-SQL-Analysis/
├── README.md
├── setup.sql
├── analysis_queries.sql
├── data_dictionary.md
├── project_report.pdf
└── outputs/
    ├── order_status.csv
    ├── category_revenue.csv
    ├── top_products.csv
    └── customer_spending.csv
```

## How to run using SQLite
1. Install DB Browser for SQLite or use the `sqlite3` command-line tool.
2. Create a database named `shop_analysis.db`.
3. Open and execute `setup.sql` to create and populate all tables.
4. Open and execute `analysis_queries.sql` to perform the analysis.
5. Export query results as CSV if required.

### Command line
```bash
sqlite3 shop_analysis.db < setup.sql
sqlite3 shop_analysis.db < analysis_queries.sql
```

## Database relationships
- One category can contain many products.
- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.
- Each order has one payment record in this sample dataset.

## Main analysis questions
1. How many orders are Delivered, Pending or Cancelled?
2. What is the total revenue from delivered orders?
3. Which products sell the most units?
4. Which product category generates the highest revenue?
5. Which customers spend the most?
6. What is the average delivered order value?
7. Which payment methods are used most?
8. Which products need restocking?

## Important assumptions
- All records are fictional and created only for learning and demonstration.
- Revenue is calculated from `order_items` for orders whose status is `Delivered`.
- Cancelled and Pending orders are excluded from delivered-sales analysis.
- Payment records are included for payment-method analysis; refunded and pending payments are excluded from the paid-payment summary.
- The sample data is small and covers May 2025 only. It is not real business data.

## Author
Student project prepared for a Data Science / SQL internship milestone. Replace this line with your name before publishing.
