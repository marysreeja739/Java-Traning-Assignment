
CREATE DATABASE RetailPriceDB;

USE RetailPriceDB;

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL
);

INSERT INTO product_price
(product_id, product_name, cost_price, selling_price)
VALUES
(101, 'Laptop', 40000.00, 45000.00),
(102, 'Keyboard', 500.00, 750.00),
(103, 'Mouse', 250.00, 400.00),
(104, 'Monitor', 8000.00, 9500.00),
(105, 'Printer', 6000.00, 7500.00),
(106, 'Headphones', 1000.00, 1500.00),
(107, 'Webcam', 1200.00, 1800.00),
(108, 'Speaker', 2000.00, 2500.00),
(109, 'USB Drive', 300.00, 450.00),
(110, 'Router', 1500.00, 2200.00);

-- Step 4: Create price_audit table
CREATE TABLE price_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM price_audit;
