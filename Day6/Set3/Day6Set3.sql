-- Create Database
CREATE DATABASE TelecomDB;
USE TelecomDB;

-- 1. Subscribers Table
CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(50),
    circle VARCHAR(30),
    plan_id INT
);

-- 2. Plans Table
CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    data_limit DECIMAL(10,2),
    monthly_charge DECIMAL(10,2)
);

-- Insert Plans
INSERT INTO plans VALUES
(1, 'Basic Plan', 2, 199),
(2, 'Standard Plan', 5, 399),
(3, 'Premium Plan', 10, 599),
(4, 'Unlimited Plan', 20, 999);

-- Insert Subscribers
INSERT INTO subscribers VALUES
(101, 'Arun Kumar', 'Chennai', 1),
(102, 'Priya Devi', 'Madurai', 2),
(103, 'Ravi Shankar', 'Chennai', 3),
(104, 'Divya Rani', 'Coimbatore', 2),
(105, 'Kavin Raj', 'Madurai', 4),
(106, 'Meena Devi', 'Chennai', 1),
(107, 'Suresh Kumar', 'Coimbatore', 3),
(108, 'Anu Mary', 'Madurai', 2),
(109, 'Vijay Kumar', 'Chennai', 4),
(110, 'Nisha Rani', 'Coimbatore', 1);

-- Add Foreign Key to Subscribers
ALTER TABLE subscribers
ADD FOREIGN KEY (plan_id) REFERENCES plans(plan_id);

-- 3. Call Records Table
CREATE TABLE call_records (
    record_id INT PRIMARY KEY,
    subscriber_id INT,
    call_minutes INT,
    data_used DECIMAL(10,2),
    usage_date DATE,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

-- Insert Call Records
INSERT INTO call_records VALUES
(1, 101, 120, 1.5, '2026-01-05'),
(2, 101, 90, 1.0, '2026-01-15'),
(3, 102, 200, 3.0, '2026-01-10'),
(4, 102, 150, 2.5, '2026-02-05'),
(5, 103, 300, 8.0, '2026-01-20'),
(6, 103, 250, 5.0, '2026-02-15'),
(7, 104, 100, 2.0, '2026-02-10'),
(8, 104, 120, 2.5, '2026-03-05'),
(9, 105, 400, 15.0, '2026-02-20'),
(10, 105, 350, 12.0, '2026-03-10'),
(11, 106, 80, 1.0, '2026-03-01'),
(12, 107, 250, 7.0, '2026-03-12'),
(13, 107, 200, 6.0, '2026-03-20'),
(14, 108, 150, 3.0, '2026-01-25'),
(15, 108, 180, 3.5, '2026-02-25'),
(16, 109, 500, 18.0, '2026-03-15'),
(17, 109, 450, 15.0, '2026-03-25'),
(18, 110, 60, 0.5, '2026-02-12');

-- 4. Invoices Table
CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_number VARCHAR(30),
    invoice_amount DECIMAL(10,2),
    invoice_date DATE,
    due_date DATE,
    payment_date DATE NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

-- Insert Invoices
INSERT INTO invoices VALUES
(1001, 101, 'INV10001', 199, '2026-01-01', '2026-01-15', '2026-01-10'),
(1002, 102, 'INV10002', 399, '2026-01-01', '2026-01-15', '2026-01-20'),
(1003, 103, 'INV10003', 599, '2026-01-01', '2026-01-15', '2026-01-12'),
(1004, 104, 'INV10004', 399, '2026-02-01', '2026-02-15', NULL),
(1005, 105, 'INV10005', 999, '2026-02-01', '2026-02-15', '2026-03-10'),
(1006, 106, 'INV10006', 199, '2026-02-01', '2026-02-15', '2026-02-14'),
(1007, 107, 'INV10007', 599, '2026-03-01', '2026-03-15', NULL),
(1008, 108, 'INV10008', 399, '2026-03-01', '2026-03-15', '2026-03-12'),
(1009, 109, 'INV10009', 999, '2026-03-01', '2026-03-15', NULL),
(1010, 110, 'INV10010', 199, '2026-03-01', '2026-03-15', '2026-03-14');

-- Verify Tables
SELECT * FROM subscribers;
SELECT * FROM plans;
SELECT * FROM call_records;
SELECT * FROM invoices;