
-- Create Database
CREATE DATABASE LogisticsDB;

USE LogisticsDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Madurai'),
(3, 'Kumar', 'Coimbatore'),
(4, 'Divya', 'Salem'),
(5, 'Ravi', 'Trichy');


CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO hubs VALUES
(1, 'Chennai Hub', 'Chennai'),
(2, 'Madurai Hub', 'Madurai'),
(3, 'Coimbatore Hub', 'Coimbatore'),
(4, 'Salem Hub', 'Salem'),
(5, 'Trichy Hub', 'Trichy'),
(6, 'Erode Hub', 'Erode');


CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(50)
);

INSERT INTO carriers VALUES
(1, 'BlueDart'),
(2, 'DTDC'),
(3, 'Delhivery'),
(4, 'Professional Courier');

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    supervisor_id INT,
    FOREIGN KEY (supervisor_id)
    REFERENCES employees(employee_id)
);

INSERT INTO employees VALUES
(1, 'Ramesh', NULL),
(2, 'Suresh', 1),
(3, 'Anitha', 1),
(4, 'Vijay', 2),
(5, 'Meena', 2),
(6, 'Karthik', 3);


CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT,
    carrier_id INT,
    source_hub_id INT,
    destination_hub_id INT,
    shipping_date DATE,
    delivery_date DATE,
    expected_date DATE,
    shipping_cost DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (carrier_id)
    REFERENCES carriers(carrier_id),

    FOREIGN KEY (source_hub_id)
    REFERENCES hubs(hub_id),

    FOREIGN KEY (destination_hub_id)
    REFERENCES hubs(hub_id)
);

INSERT INTO shipments VALUES
(101, 1, 1, 1, 2, '2026-12-01', '2026-12-04', '2026-12-02', 500),
(102, 2, 2, 2, 3, '2026-12-02', '2026-12-04', '2026-12-04', 300),
(103, 3, 1, 3, 1, '2026-12-03', '2026-12-08', '2026-12-05', 700),
(104, 1, 3, 1, 4, '2026-12-04', '2026-12-07', '2026-12-06', 450),
(105, 4, 2, 4, 2, '2026-12-05', '2026-12-06', '2026-12-07', 250),
(106, 5, 3, 5, 1, '2026-12-06', '2026-12-10', '2026-12-08', 600),
(107, 2, 1, 2, 5, '2026-12-07', '2026-12-08', '2026-12-09', 350),
(108, 3, 4, 3, 2, '2026-12-08', '2026-12-13', '2026-12-10', 800),
(109, 4, 3, 4, 3, '2026-12-09', '2026-12-10', '2026-12-11', 400),
(110, 5, 2, 5, 4, '2026-12-10', '2026-12-15', '2026-12-12', 900),
(111, 1, 1, 1, 3, '2026-12-11', '2026-12-12', '2026-12-13', 550),
(112, 2, 4, 2, 4, '2026-12-12', '2026-12-17', '2026-12-14', 650);


CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT,
    event_description VARCHAR(100),
    event_date DATE,

    FOREIGN KEY (shipment_id)
    REFERENCES shipments(shipment_id)
);

INSERT INTO delivery_events VALUES
(1, 101, 'Shipment Dispatched', '2026-12-01'),
(2, 101, 'Shipment Delivered', '2026-12-04'),
(3, 102, 'Shipment Dispatched', '2026-12-02'),
(4, 102, 'Shipment Delivered', '2026-12-04'),
(5, 103, 'Shipment Dispatched', '2026-12-03'),
(6, 103, 'Shipment Delayed', '2026-12-06'),
(7, 103, 'Shipment Delivered', '2026-12-08'),
(8, 104, 'Shipment Dispatched', '2026-12-04'),
(9, 104, 'Shipment Delivered', '2026-12-07'),
(10, 105, 'Shipment Delivered', '2026-12-06'),
(11, 106, 'Shipment Delayed', '2026-12-09'),
(12, 106, 'Shipment Delivered', '2026-12-10'),
(13, 107, 'Shipment Delivered', '2026-12-08'),
(14, 108, 'Shipment Delayed', '2026-12-11'),
(15, 108, 'Shipment Delivered', '2026-12-13'),
(16, 109, 'Shipment Delivered', '2026-12-10'),
(17, 110, 'Shipment Delayed', '2026-12-14'),
(18, 110, 'Shipment Delivered', '2026-12-15'),
(19, 111, 'Shipment Delivered', '2026-12-12'),
(20, 112, 'Shipment Delayed', '2026-12-16'),
(21, 112, 'Shipment Delivered', '2026-12-17');


SELECT * FROM customers;
SELECT * FROM hubs;
SELECT * FROM carriers;
SELECT * FROM employees;
SELECT * FROM shipments;
SELECT * FROM delivery_events;
