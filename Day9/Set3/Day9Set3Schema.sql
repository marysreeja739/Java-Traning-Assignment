
CREATE DATABASE TelecomDB;

USE TelecomDB;

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100),
    subscriber_type VARCHAR(20) NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0,
    plan_id INT,
    activation_date DATE,
    validity_end_date DATE,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    CHECK (balance >= 0),
    CHECK (subscriber_type IN ('PREPAID', 'POSTPAID'))
);


CREATE TABLE plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(100) NOT NULL,
    plan_type VARCHAR(20) NOT NULL,
    recharge_amount DECIMAL(10,2) NOT NULL,
    validity_days INT NOT NULL,
    data_limit VARCHAR(50),
    call_limit VARCHAR(50),
    CHECK (recharge_amount > 0),
    CHECK (validity_days > 0),
    CHECK (plan_type IN ('PREPAID', 'POSTPAID'))
);

ALTER TABLE subscribers
ADD CONSTRAINT fk_subscriber_plan
FOREIGN KEY (plan_id)
REFERENCES plans(plan_id)
ON UPDATE CASCADE
ON DELETE RESTRICT;


CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    plan_id INT NOT NULL,
    recharge_amount DECIMAL(10,2) NOT NULL,
    recharge_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    balance_after_recharge DECIMAL(10,2),
    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (plan_id)
        REFERENCES plans(plan_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CHECK (recharge_amount > 0),
    CHECK (balance_after_recharge >= 0)
);


CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    notification_message VARCHAR(255),
    notification_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    notification_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


INSERT INTO plans
(plan_name, plan_type, recharge_amount, validity_days,
 data_limit, call_limit)
VALUES
('Basic 28 Days', 'PREPAID', 199, 28, '1 GB/day', 'Unlimited'),
('Smart 56 Days', 'PREPAID', 399, 56, '1.5 GB/day', 'Unlimited'),
('Premium 84 Days', 'PREPAID', 599, 84, '2 GB/day', 'Unlimited'),
('Postpaid Monthly', 'POSTPAID', 499, 30, '50 GB', 'Unlimited'),
('Postpaid Premium', 'POSTPAID', 799, 30, '100 GB', 'Unlimited');


INSERT INTO subscribers
(subscriber_name, phone_number, email, subscriber_type,
 balance, plan_id, activation_date, validity_end_date,
 account_status)
VALUES
('Arun Kumar', '9876500001', 'arun@gmail.com',
 'PREPAID', 25, 1, '2026-10-01', '2027-01-05', 'ACTIVE'),

('Priya Sharma', '9876500002', 'priya@gmail.com',
 'PREPAID', 120, 2, '2026-09-15', '2027-02-10', 'ACTIVE'),

('Rahul Raj', '9876500003', 'rahul@gmail.com',
 'PREPAID', 40, 1, '2026-11-01', '2026-12-30', 'ACTIVE'),

('Divya M', '9876500004', 'divya@gmail.com',
 'PREPAID', 15, 3, '2026-08-10', '2027-01-15', 'ACTIVE'),

('Kavin S', '9876500005', 'kavin@gmail.com',
 'PREPAID', 75, 2, '2026-10-20', '2027-02-15', 'ACTIVE'),

('Meena R', '9876500006', 'meena@gmail.com',
 'POSTPAID', 300, 4, '2026-07-01', '2027-01-01', 'ACTIVE'),

('Vijay Kumar', '9876500007', 'vijay@gmail.com',
 'PREPAID', 10, 1, '2026-11-10', '2026-12-29', 'ACTIVE'),

('Anitha P', '9876500008', 'anitha@gmail.com',
 'POSTPAID', 500, 5, '2026-06-01', '2027-01-01', 'ACTIVE'),

('Suresh B', '9876500009', 'suresh@gmail.com',
 'PREPAID', 200, 3, '2026-09-01', '2027-01-20', 'ACTIVE'),

('Nisha K', '9876500010', 'nisha@gmail.com',
 'PREPAID', 45, 1, '2026-11-15', '2027-01-10', 'ACTIVE');

INSERT INTO recharge_history
(subscriber_id, plan_id, recharge_amount, balance_after_recharge)
VALUES
(1, 1, 199, 224),
(2, 2, 399, 519),
(3, 1, 199, 239),
(4, 3, 599, 614),
(5, 2, 399, 474),
(7, 1, 199, 209),
(9, 3, 599, 799),
(10, 1, 199, 244);

SHOW TABLES;

SELECT * FROM subscribers;

SELECT * FROM plans;

SELECT * FROM recharge_history;

SELECT * FROM notifications;