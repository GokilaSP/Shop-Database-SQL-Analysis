# Data Dictionary

| Table | Column | Meaning |
|---|---|---|
| customers | customer_id | Unique customer identifier (primary key) |
| customers | customer_name | Customer full name |
| customers | city | Customer city |
| customers | signup_date | Date the customer registered |
| categories | category_id | Unique category identifier (primary key) |
| categories | category_name | Product category name |
| products | product_id | Unique product identifier (primary key) |
| products | product_name | Product name |
| products | category_id | Category reference (foreign key) |
| products | unit_price | Current listed unit price |
| products | stock_quantity | Available inventory quantity |
| orders | order_id | Unique order identifier (primary key) |
| orders | customer_id | Customer reference (foreign key) |
| orders | order_date | Date of order |
| orders | order_status | Delivered, Pending or Cancelled |
| order_items | order_item_id | Unique line-item identifier |
| order_items | order_id | Order reference (foreign key) |
| order_items | product_id | Product reference (foreign key) |
| order_items | quantity | Number of units in the line item |
| order_items | unit_price | Price charged per unit at order time |
| payments | payment_id | Unique payment identifier |
| payments | order_id | Related order (unique foreign key) |
| payments | payment_method | UPI, Card, Net Banking or Cash |
| payments | payment_status | Paid, Pending or Refunded |
| payments | amount | Payment amount |
