
CREATE DATABASE InsuranceDB;
USE InsuranceDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    dob DATE
);

INSERT INTO customers VALUES
(101, 'Arun Kumar', '1985-05-12'),
(102, 'Priya Devi', '1992-08-20'),
(103, 'Ravi Shankar', '1975-03-15'),
(104, 'Divya Rani', '2000-11-10'),
(105, 'Kavin Raj', '1988-01-25'),
(106, 'Meena Devi', '1998-06-18'),
(107, 'Suresh Kumar', '1965-09-05'),
(108, 'Anu Mary', '2003-12-22');

-- 2. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

INSERT INTO products VALUES
(1, 'Health Insurance'),
(2, 'Life Insurance'),
(3, 'Vehicle Insurance'),
(4, 'Travel Insurance');

-- 3. Agents Table
CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(50)
);

INSERT INTO agents VALUES
(201, 'Ramesh'),
(202, 'Sathya'),
(203, 'Karthik'),
(204, 'Nisha'),
(205, 'Priya'),
(206, 'Vijay');

-- 4. Policies Table
CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(20),
    customer_id INT,
    product_id INT,
    agent_id INT,
    premium DECIMAL(10,2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

INSERT INTO policies VALUES
(1001, 'POL100001', 101, 1, 201, 12000, '2026-01-01', '2027-01-01', 'Active'),
(1002, 'POL100002', 101, 2, 202, 18000, '2026-02-01', '2027-02-01', 'Active'),
(1003, 'POL100003', 102, 1, 201, 15000, '2026-03-01', '2026-12-30', 'Active'),
(1004, 'POL100004', 103, 3, 203, 10000, '2026-01-15', '2027-01-15', 'Active'),
(1005, 'POL100005', 104, 4, 204, 8000, '2026-04-01', '2026-12-28', 'Active'),
(1006, 'POL100006', 105, 2, 205, 20000, '2026-05-01', '2027-05-01', 'Active'),
(1007, 'POL100007', 106, 1, 202, 14000, '2025-01-01', '2026-01-01', 'Expired'),
(1008, 'POL100008', 107, 3, 203, 11000, '2026-06-01', '2027-06-01', 'Active'),
(1009, 'POL100009', 108, 4, 204, 9000, '2026-07-01', '2027-07-01', 'Active'),
(1010, 'POL100010', 102, 2, 205, 16000, '2026-08-01', '2027-08-01', 'Active'),
(1011, 'POL100011', 103, 1, 206, 13000, '2026-09-01', '2026-12-31', 'Active'),
(1012, 'POL100012', 105, 3, 206, 12000, '2026-10-01', '2027-10-01', 'Active'),
(1013, 'POL100013', 101, 1, 201, 17000, '2026-11-01', '2027-11-01', 'Active'),
(1014, 'POL100014', 107, 2, 202, 22000, '2025-01-01', '2026-02-01', 'Expired'),
(1015, 'POL100015', 104, 4, 205, 10000, '2026-12-01', '2027-12-01', 'Active');

CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

INSERT INTO claims VALUES
(501, 1001, 5000, '2026-02-10'),
(502, 1001, 2000, '2026-05-15'),
(503, 1002, 12000, '2026-03-20'),
(504, 1003, 4000, '2026-04-10'),
(505, 1004, 8000, '2026-06-15'),
(506, 1006, 15000, '2026-07-20'),
(507, 1008, 3000, '2026-08-10'),
(508, 1010, 9000, '2026-09-05'),
(509, 1011, 6000, '2026-10-12'),
(510, 1013, 10000, '2026-11-15');