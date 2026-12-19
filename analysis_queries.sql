-- SQL Analysis Queries
-- Run setup.sql first. Queries use standard SQL and work in SQLite / MySQL 8+.

-- 1. View all customers
SELECT * FROM customers ORDER BY customer_id;

-- 2. Total number of orders by status
SELECT order_status, COUNT(*) AS order_count
FROM orders GROUP BY order_status ORDER BY order_count DESC;

-- 3. Revenue from delivered orders (based on order items)
SELECT ROUND(SUM(oi.quantity * oi.unit_price), 2) AS delivered_revenue
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

-- 4. Top 5 products by quantity sold (delivered orders only)
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- 5. Revenue by product category
SELECT c.category_name,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;

-- 6. Customer-wise spending on delivered orders
SELECT c.customer_name,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 7. Average delivered order value
SELECT ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_values;

-- 8. Payment method usage
SELECT payment_method, COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS payment_amount
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY transaction_count DESC;

-- 9. Products with low stock (less than 40 units)
SELECT product_name, stock_quantity
FROM products WHERE stock_quantity < 40
ORDER BY stock_quantity;

-- 10. Monthly sales summary (sample data covers May 2025)
SELECT substr(o.order_date, 1, 7) AS sales_month,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY substr(o.order_date, 1, 7);

-- 11. Customers who have never placed an order
SELECT c.customer_id, c.customer_name
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 12. Product sales with a LEFT JOIN (includes products with zero sales)
SELECT p.product_name,
       COALESCE(SUM(CASE WHEN o.order_status = 'Delivered'
                         THEN oi.quantity ELSE 0 END), 0) AS units_sold
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;
