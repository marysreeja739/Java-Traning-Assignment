
CREATE DATABASE InsuranceDay9DB;

USE InsuranceDay9DB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    date_of_birth DATE,
    national_id VARCHAR(30)
) ;

CREATE TABLE policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    policy_type VARCHAR(50) NOT NULL,
    start_date DATE,
    renewal_date DATE NOT NULL,
    premium_due_date DATE NOT NULL,
    premium_amount DECIMAL(10,2) NOT NULL,
    no_claim_years INT DEFAULT 0,
    policy_status VARCHAR(20) DEFAULT 'ACTIVE',
    FOREIGN KEY (customer_id)REFERENCES customers(customer_id),
    CHECK (premium_amount >= 0),
    CHECK (no_claim_years >= 0)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    claim_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (policy_id)REFERENCES policies(policy_id),
    CHECK (claim_amount >= 0)
);

CREATE TABLE premium_payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    payment_date DATE,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'UNPAID',
    FOREIGN KEY (policy_id)REFERENCES policies(policy_id),
    CHECK (amount >= 0)
);

CREATE TABLE renewal_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    old_premium DECIMAL(10,2),
    new_premium DECIMAL(10,2),
    renewal_date DATE,
    remarks VARCHAR(255),
    FOREIGN KEY (policy_id)REFERENCES policies(policy_id)
) ;

CREATE TABLE policy_status_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (policy_id)REFERENCES policies(policy_id)
);

INSERT INTO customers
(customer_name, phone, email, address, date_of_birth, national_id)
VALUES
('Arun', '9876543210', 'arun@gmail.com', 'Chennai', '1995-05-10', 'ID101'),
('Priya', '9876543211', 'priya@gmail.com', 'Madurai', '1998-08-15', 'ID102'),
('Rahul', '9876543212', 'rahul@gmail.com', 'Coimbatore', '1990-02-20', 'ID103'),
('Divya', '9876543213', 'divya@gmail.com', 'Trichy', '1996-11-25', 'ID104'),
('Kavin', '9876543214', 'kavin@gmail.com', 'Salem', '1993-04-12', 'ID105');


INSERT INTO policies
(customer_id, policy_type, start_date, renewal_date,
 premium_due_date, premium_amount, no_claim_years, policy_status)
VALUES
(1, 'Health', '2024-01-01',
 CURDATE() + INTERVAL 15 DAY,
 CURDATE() + INTERVAL 15 DAY, 12000, 2, 'ACTIVE'),

(2, 'Life', '2023-06-01',
 CURDATE() + INTERVAL 20 DAY,
 CURDATE() + INTERVAL 20 DAY, 18000, 3, 'ACTIVE'),

(3, 'Vehicle', '2024-03-01',
 CURDATE() + INTERVAL 40 DAY,
 CURDATE() + INTERVAL 40 DAY, 8000, 1, 'ACTIVE'),

(4, 'Health', '2023-09-01',
 CURDATE() - INTERVAL 5 DAY,
 CURDATE() - INTERVAL 5 DAY, 10000, 0, 'ACTIVE'),

(5, 'Vehicle', '2023-02-01',
 CURDATE() - INTERVAL 10 DAY,
 CURDATE() - INTERVAL 10 DAY, 9000, 2, 'ACTIVE');



INSERT INTO claims
(policy_id, claim_date, claim_amount, claim_status)
VALUES
(1, '2025-01-10', 5000, 'APPROVED'),
(2, '2025-02-15', 8000, 'PENDING'),
(3, '2025-03-20', 3000, 'APPROVED'),
(4, '2025-04-10', 4000, 'REJECTED'),
(5, '2025-05-15', 6000, 'PENDING');


INSERT INTO premium_payments
(policy_id, payment_date, amount, payment_status)
VALUES
(1, CURDATE() - INTERVAL 350 DAY, 12000, 'PAID'),
(2, CURDATE() - INTERVAL 340 DAY, 18000, 'PAID'),
(3, CURDATE() - INTERVAL 320 DAY, 8000, 'PAID'),
(4, CURDATE() - INTERVAL 40 DAY, 10000, 'UNPAID'),
(5, CURDATE() - INTERVAL 45 DAY, 9000, 'UNPAID');

SHOW TABLES;

SELECT * FROM customers;
SELECT * FROM policies;
SELECT * FROM claims;
SELECT * FROM premium_payments;
SELECT * FROM renewal_audit;
SELECT * FROM policy_status_log;
