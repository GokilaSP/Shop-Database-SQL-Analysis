-- Shop Database SQL Analysis
-- Compatible with SQLite 3 and MySQL 8+ (minor type syntax differences are acceptable).

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL CHECK (stock_quantity >= 0),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Sample data for the shop database
INSERT INTO customers VALUES
(1,'Aarav Kumar','Chennai','2025-01-10'),
(2,'Diya Sharma','Bengaluru','2025-01-15'),
(3,'Rohan Das','Chennai','2025-02-02'),
(4,'Meera Iyer','Coimbatore','2025-02-18'),
(5,'Arjun Rao','Hyderabad','2025-03-05'),
(6,'Ananya Singh','Bengaluru','2025-03-21'),
(7,'Kabir Nair','Chennai','2025-04-11'),
(8,'Sara Joseph','Madurai','2025-04-25');

INSERT INTO categories VALUES
(1,'Electronics'),(2,'Stationery'),(3,'Home & Kitchen'),(4,'Accessories');

INSERT INTO products VALUES
(101,'Wireless Mouse',1,599.00,45),
(102,'USB Keyboard',1,899.00,30),
(103,'Notebook Pack',2,180.00,100),
(104,'Gel Pen Set',2,120.00,150),
(105,'Water Bottle',3,350.00,60),
(106,'Desk Lamp',3,750.00,25),
(107,'Laptop Sleeve',4,650.00,40),
(108,'Phone Stand',4,250.00,75);

INSERT INTO orders VALUES
(1001,1,'2025-05-01','Delivered'),
(1002,2,'2025-05-02','Delivered'),
(1003,3,'2025-05-03','Delivered'),
(1004,4,'2025-05-04','Cancelled'),
(1005,5,'2025-05-05','Delivered'),
(1006,6,'2025-05-06','Delivered'),
(1007,1,'2025-05-08','Delivered'),
(1008,7,'2025-05-09','Pending'),
(1009,8,'2025-05-10','Delivered'),
(1010,2,'2025-05-12','Delivered'),
(1011,3,'2025-05-14','Delivered'),
(1012,5,'2025-05-15','Delivered');

INSERT INTO order_items VALUES
(1,1001,101,2,599.00),(2,1001,103,3,180.00),
(3,1002,102,1,899.00),(4,1002,104,2,120.00),
(5,1003,105,2,350.00),(6,1003,108,1,250.00),
(7,1004,106,1,750.00),
(8,1005,107,1,650.00),(9,1005,101,1,599.00),
(10,1006,103,5,180.00),(11,1006,104,3,120.00),
(12,1007,102,1,899.00),(13,1007,106,1,750.00),
(14,1008,108,2,250.00),
(15,1009,105,1,350.00),(16,1009,107,1,650.00),
(17,1010,101,1,599.00),(18,1010,104,4,120.00),
(19,1011,103,2,180.00),(20,1011,108,2,250.00),
(21,1012,102,1,899.00),(22,1012,105,2,350.00);

INSERT INTO payments VALUES
(501,1001,'UPI','Paid',1738.00),
(502,1002,'Card','Paid',1139.00),
(503,1003,'UPI','Paid',950.00),
(504,1004,'Card','Refunded',750.00),
(505,1005,'Net Banking','Paid',1249.00),
(506,1006,'UPI','Paid',1260.00),
(507,1007,'Card','Paid',1649.00),
(508,1008,'UPI','Pending',500.00),
(509,1009,'Cash','Paid',1000.00),
(510,1010,'UPI','Paid',1079.00),
(511,1011,'Card','Paid',860.00),
(512,1012,'Net Banking','Paid',1599.00);
