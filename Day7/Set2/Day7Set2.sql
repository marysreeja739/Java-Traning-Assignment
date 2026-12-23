
CREATE DATABASE BankLoanDB;

USE BankLoanDB;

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
(5, 'Ravi', 'Trichy'),
(6, 'Meena', 'Erode'),
(7, 'Suresh', 'Chennai');

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO branches VALUES
(1, 'Chennai Main Branch', 'Chennai'),
(2, 'Madurai Branch', 'Madurai'),
(3, 'Coimbatore Branch', 'Coimbatore'),
(4, 'Salem Branch', 'Salem'),
(5, 'Trichy Branch', 'Trichy'),
(6, 'Erode Branch', 'Erode');


CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    loan_amount DECIMAL(12,2),
    loan_date DATE,
    loan_status VARCHAR(30),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
    REFERENCES branches(branch_id)
);

INSERT INTO loans VALUES
(101, 1, 1, 500000, '2026-01-10', 'Active'),
(102, 2, 2, 300000, '2026-02-15', 'Active'),
(103, 3, 3, 700000, '2026-03-20', 'Active'),
(104, 1, 2, 400000, '2026-04-05', 'Active'),
(105, 4, 4, 250000, '2026-04-15', 'Active'),
(106, 5, 1, 600000, '2026-05-10', 'Active'),
(107, 2, 3, 350000, '2026-05-20', 'Active'),
(108, 6, 5, 800000, '2026-06-01', 'Active'),
(109, 3, 1, 450000, '2026-06-15', 'Active'),
(110, 4, 4, 900000, '2026-07-01', 'Active'),
(111, 5, 2, 550000, '2026-07-10', 'Active'),
(112, 7, 3, 650000, '2026-07-15', 'Active');


CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    repayment_date DATE,
    repayment_amount DECIMAL(10,2),
    instalment_number INT,
    payment_status VARCHAR(30),

    FOREIGN KEY (loan_id)
    REFERENCES loans(loan_id)
);

INSERT INTO repayments VALUES
(1, 101, '2026-08-01', 10000, 1, 'Paid'),
(2, 101, '2026-09-01', 10000, 2, 'Paid'),
(3, 101, '2026-10-01', 10000, 3, 'Paid'),
(4, 101, '2026-11-01', 10000, 4, 'Paid'),
(5, 102, '2026-08-05', 8000, 1, 'Paid'),
(6, 102, '2026-09-05', 8000, 2, 'Paid'),
(7, 103, '2026-07-10', 12000, 1, 'Paid'),
(8, 103, '2026-08-10', 12000, 2, 'Paid'),
(9, 103, '2026-09-10', 12000, 3, 'Paid'),
(10, 104, '2026-07-15', 9000, 1, 'Paid'),
(11, 104, '2026-08-15', 9000, 2, 'Paid'),
(12, 105, '2026-08-20', 7000, 1, 'Paid'),
(13, 106, '2026-07-25', 11000, 1, 'Paid'),
(14, 106, '2026-08-25', 11000, 2, 'Paid'),
(15, 107, '2026-09-01', 8500, 1, 'Paid'),
(16, 108, '2026-07-05', 15000, 1, 'Paid'),
(17, 109, '2026-08-10', 9500, 1, 'Paid'),
(18, 110, '2026-07-15', 16000, 1, 'Paid'),
(19, 111, '2026-08-20', 10000, 1, 'Paid'),
(20, 112, '2026-09-10', 12000, 1, 'Paid');

CREATE TABLE guarantors (
    guarantor_id INT PRIMARY KEY,
    loan_id INT,
    guarantor_customer_id INT,

    FOREIGN KEY (loan_id)
    REFERENCES loans(loan_id),

    FOREIGN KEY (guarantor_customer_id)
    REFERENCES customers(customer_id)
);

INSERT INTO guarantors VALUES
(1, 101, 2),
(2, 102, 1),
(3, 103, 4),
(4, 104, 3),
(5, 105, 1),
(6, 106, 2),
(7, 107, 5),
(8, 108, 3),
(9, 109, 6),
(10, 110, 5);


SELECT * FROM customers;

SELECT * FROM branches;

SELECT * FROM loans;

SELECT * FROM repayments;

SELECT * FROM guarantors;
