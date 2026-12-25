CREATE DATABASE RetailInventoryDB;
USE RetailInventoryDB;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category_id INT,
    stock INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO products VALUES
(101, 'Laptop', 1, 20),
(102, 'Mobile', 1, 15),
(103, 'Headphones', 1, 8),
(104, 'T-Shirt', 2, 30),
(105, 'Jeans', 2, 12),
(106, 'Jacket', 2, 5),
(107, 'Java Book', 3, 25),
(108, 'Python Book', 3, 10),
(109, 'SQL Book', 3, 6);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_date DATE,
    total_amount DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO orders VALUES
(1, 'Sreeja', '2026-10-05', 50000),
(2, 'Mary', '2026-10-10', 30000),
(3, 'John', '2026-11-02', 15000),
(4, 'David', '2026-11-15', 25000),
(5, 'Peter', '2026-12-01', 40000),
(6, 'Anu', '2026-12-10', 12000);

INSERT INTO order_items VALUES
(1, 1, 101, 2, 50000),
(2, 1, 103, 1, 2000),
(3, 2, 102, 3, 30000),
(4, 3, 105, 2, 15000),
(5, 4, 104, 5, 25000),
(6, 5, 107, 4, 10000),
(7, 5, 108, 2, 15000),
(8, 6, 109, 3, 4000);