
CREATE DATABASE BankDB;

USE BankDB;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50) NOT NULL,
    balance DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

INSERT INTO accounts VALUES
(101, 'Sreeja', 10000.00, 'ACTIVE'),
(102, 'Mary', 5000.00, 'ACTIVE'),
(103, 'John', 8000.00, 'ACTIVE'),
(104, 'David', 3000.00, 'INACTIVE'),
(105, 'Peter', 12000.00, 'ACTIVE');

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    transaction_type VARCHAR(10) NOT NULL,
    FOREIGN KEY (account_id)
    REFERENCES accounts(account_id)
);

INSERT INTO transactions
(account_id, transaction_date, amount, transaction_type)
VALUES
(101, '2026-12-01', 1000, 'CREDIT'),
(101, '2026-12-05', 500, 'DEBIT'),
(101, '2026-12-10', 2000, 'CREDIT'),
(101, '2026-12-15', 300, 'DEBIT'),
(101, '2026-12-20', 1000, 'CREDIT'),
(102, '2026-12-02', 1500, 'CREDIT'),
(102, '2026-12-08', 500, 'DEBIT'),
(103, '2026-12-04', 2000, 'CREDIT'),
(103, '2026-12-12', 1000, 'DEBIT'),
(105, '2026-12-18', 3000, 'CREDIT');

SELECT * FROM accounts;

SELECT * FROM transactions;
