
CREATE DATABASE RetailOrderDB;
USE RetailOrderDB;


CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);



CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(15),
    supplier_email VARCHAR(100)
);


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    cost_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    FOREIGN KEY (category_id)REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id)REFERENCES suppliers(supplier_id),
    CHECK (cost_price >= 0),
    CHECK (selling_price >= 0),
    CHECK (stock_quantity >= 0),
    CHECK (reorder_level >= 0)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    total_amount DECIMAL(10,2) DEFAULT 0,
    CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)REFERENCES orders(order_id),
    FOREIGN KEY (product_id)REFERENCES products(product_id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);


CREATE TABLE order_followups (
    followup_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    followup_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (order_id)REFERENCES orders(order_id)
);

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Furniture');


INSERT INTO suppliers
(supplier_name, supplier_phone, supplier_email)
VALUES
('ABC Suppliers', '9876543210', 'abc@gmail.com'),
('XYZ Traders', '9876543211', 'xyz@gmail.com'),
('Global Products', '9876543212', 'global@gmail.com');


INSERT INTO products
(product_name, category_id, supplier_id,
 cost_price, selling_price, stock_quantity, reorder_level)
VALUES
('Laptop', 1, 1, 35000, 45000, 20, 5),
('Mouse', 1, 1, 300, 500, 8, 10),
('Keyboard', 1, 2, 500, 800, 15, 5),
('T-Shirt', 2, 2, 200, 400, 5, 10),
('Office Chair', 3, 3, 2500, 4000, 12, 5),
('Monitor', 1, 1, 7000, 9500, 3, 5);


INSERT INTO orders
(customer_name, order_date, order_status, total_amount)
VALUES
('Arun', NOW() - INTERVAL 5 DAY, 'PENDING', 46000),
('Priya', NOW() - INTERVAL 4 DAY, 'PENDING', 4800),
('Rahul', NOW() - INTERVAL 2 DAY, 'PROCESSING', 9500),
('Divya', NOW() - INTERVAL 1 DAY, 'DELIVERED', 400),
('Kavin', NOW() - INTERVAL 6 DAY, 'PENDING', 800);


-- INSERT SAMPLE ORDER ITEMS

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 45000),
(1, 2, 2, 500),
(2, 5, 1, 4000),
(2, 3, 1, 800),
(3, 6, 1, 9500),
(4, 4, 1, 400),
(5, 3, 1, 800);


SHOW TABLES;

SELECT * FROM categories;
SELECT * FROM suppliers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM order_followups;