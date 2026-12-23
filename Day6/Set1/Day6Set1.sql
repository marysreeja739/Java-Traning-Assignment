
CREATE DATABASE RetailSalesDB;

USE RetailSalesDB;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50)
);


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);


INSERT INTO customers VALUES
(101, 'Arun', 'Kumar', 'Chennai'),
(102, 'Priya', 'Devi', 'Madurai'),
(103, 'Ravi', 'Shankar', 'Chennai'),
(104, 'Divya', 'Rani', 'Sivakasi'),
(105, 'Kavin', 'Raj', 'Madurai'),
(106, 'Meena', 'Devi', 'Chennai'),
(107, 'Suresh', 'Kumar', 'Sivakasi'),
(108, 'Anu', 'Mary', 'Madurai');


INSERT INTO products VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Mobile', 'Electronics'),
(3, 'Headphones', 'Accessories'),
(4, 'Keyboard', 'Accessories'),
(5, 'Mouse', 'Accessories'),
(6, 'Chair', 'Furniture');


INSERT INTO orders VALUES
(1001, 101, '2026-01-05'),
(1002, 101, '2026-01-10'),
(1003, 101, '2026-02-05'),
(1004, 101, '2026-02-15'),
(1005, 102, '2026-03-01'),
(1006, 102, '2026-03-05'),
(1007, 102, '2026-03-10'),
(1008, 103, '2026-03-15'),
(1009, 104, '2026-03-15'),
(1010, 104, '2026-03-20'),
(1011, 105, '2026-03-21'),
(1012, 107, '2026-03-22');


INSERT INTO order_items VALUES
(1, 1001, 1, 2, 50000),
(2, 1001, 3, 2, 2000),
(3, 1002, 2, 2, 30000),
(4, 1002, 4, 5, 1000),
(5, 1003, 1, 1, 50000),
(6, 1003, 5, 10, 500),
(7, 1004, 2, 1, 30000),
(8, 1004, 3, 5, 2000),
(9, 1005, 1, 1, 50000),
(10, 1005, 4, 2, 1000),
(11, 1006, 2, 2, 30000),
(12, 1006, 5, 5, 500),
(13, 1007, 3, 10, 2000),
(14, 1007, 6, 2, 5000),
(15, 1008, 1, 1, 50000),
(16, 1008, 2, 1, 30000),
(17, 1009, 4, 5, 1000),
(18, 1009, 5, 10, 500),
(19, 1010, 6, 4, 5000),
(20, 1011, 3, 5, 2000),
(21, 1012, 2, 1, 30000);


INSERT INTO payments VALUES
(1, 1001, 104000, '2026-01-05'),
(2, 1002, 65000, '2026-01-10'),
(3, 1003, 55000, '2026-02-05'),
(4, 1004, 40000, '2026-02-15'),
(5, 1006, 62500, '2026-03-05'),
(6, 1007, 30000, '2026-03-10'),
(7, 1009, 10000, '2026-03-15'),
(8, 1010, 20000, '2026-03-20'),
(9, 1012, 30000, '2026-03-22');


SHOW TABLES;


SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;


DESC customers;
DESC products;
DESC orders;
DESC order_items;
DESC payments;
