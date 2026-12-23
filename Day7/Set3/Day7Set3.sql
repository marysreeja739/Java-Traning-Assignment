
CREATE DATABASE RetailReturnsDB;
USE RetailReturnsDB;

-- 1. Stores
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(50),
    region VARCHAR(30)
);

INSERT INTO stores VALUES
(1, 'Chennai Store', 'South'),
(2, 'Madurai Store', 'South'),
(3, 'Bangalore Store', 'South'),
(4, 'Mumbai Store', 'West'),
(5, 'Pune Store', 'West');

-- 2. Employees
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT,
    store_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

INSERT INTO employees VALUES
(101, 'Arun', NULL, 1),
(102, 'Priya', 101, 1),
(103, 'Kumar', 101, 2),
(104, 'Divya', NULL, 2),
(105, 'Ravi', 104, 3),
(106, 'Meena', NULL, 4),
(107, 'Suresh', 106, 5);

-- 3. Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Anu', 'Chennai'),
(2, 'Bala', 'Madurai'),
(3, 'Charan', 'Bangalore'),
(4, 'Deepa', 'Mumbai'),
(5, 'Elango', 'Pune'),
(6, 'Farah', 'Chennai'),
(7, 'Gokul', 'Madurai');

-- 4. Products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(201, 'Laptop', 'Electronics', 50000),
(202, 'Mobile', 'Electronics', 20000),
(203, 'Headphones', 'Accessories', 2000),
(204, 'Shoes', 'Fashion', 3000),
(205, 'Watch', 'Accessories', 5000),
(206, 'Bag', 'Fashion', 1500);

-- 5. Sales
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    store_id INT,
    sale_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

INSERT INTO sales VALUES
(301, 1, 1, '2026-08-01'),
(302, 2, 2, '2026-08-05'),
(303, 3, 3, '2026-08-10'),
(304, 4, 4, '2026-08-15'),
(305, 5, 5, '2026-08-20'),
(306, 1, 1, '2026-09-01'),
(307, 6, 2, '2026-09-05'),
(308, 7, 3, '2026-09-10'),
(309, 2, 4, '2026-09-15'),
(310, 3, 5, '2026-09-20');

-- 6. Sale items
CREATE TABLE sale_items (
    sale_item_id INT PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO sale_items VALUES
(401, 301, 201, 10, 50000),
(402, 301, 202, 20, 20000),
(403, 302, 203, 10, 2000),
(404, 302, 204, 10, 3000),
(405, 303, 201, 5, 50000),
(406, 303, 205, 10, 5000),
(407, 304, 202, 10, 20000),
(408, 304, 206, 20, 1500),
(409, 305, 203, 20, 2000),
(410, 305, 204, 20, 3000),
(411, 306, 201, 10, 50000),
(412, 306, 205, 10, 5000),
(413, 307, 202, 10, 20000),
(414, 307, 203, 10, 2000),
(415, 308, 204, 10, 3000),
(416, 308, 206, 10, 1500),
(417, 309, 201, 5, 50000),
(418, 309, 202, 5, 20000),
(419, 310, 205, 10, 5000),
(420, 310, 206, 10, 1500);

-- 7. Returns
CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    sale_item_id INT,
    return_date DATE,
    return_quantity INT,
    return_reason VARCHAR(100),
    FOREIGN KEY (sale_item_id) REFERENCES sale_items(sale_item_id)
);

INSERT INTO returns VALUES
(501, 401, '2026-08-10', 2, 'Damaged product'),
(502, 402, '2026-08-12', 5, 'Wrong item'),
(503, 403, '2026-08-15', 2, 'Defective product'),
(504, 405, '2026-08-20', 1, 'Damaged product'),
(505, 406, '2026-08-22', 3, 'Wrong item'),
(506, 407, '2026-08-25', 2, 'Defective product'),
(507, 409, '2026-09-01', 5, 'Damaged product'),
(508, 411, '2026-09-05', 1, 'Wrong item'),
(509, 413, '2026-09-10', 2, 'Defective product'),
(510, 415, '2026-09-15', 3, 'Damaged product'),
(511, 417, '2026-09-20', 1, 'Wrong item');

-- 8. Refunds
CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT,
    refund_amount DECIMAL(10,2),
    refund_date DATE,
    processed_by_employee_id INT NULL,
    FOREIGN KEY (return_id) REFERENCES returns(return_id),
    FOREIGN KEY (processed_by_employee_id) REFERENCES employees(employee_id)
);

INSERT INTO refunds VALUES
(601, 501, 100000, '2026-08-11', 102),
(602, 502, 100000, '2026-08-13', 103),
(603, 503, 4000, '2026-08-16', 105),
(604, 505, 15000, '2026-08-23', 102),
(605, 507, 10000, '2026-09-02', 107),
(606, 508, 50000, '2026-09-06', NULL),
(607, 510, 9000, '2026-09-16', 105);
