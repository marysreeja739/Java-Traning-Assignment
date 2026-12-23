USE BankBranchAccounts;
INSERT INTO Customer (Customer_Code, Customer_Name, Address)
VALUES
('C101', 'Arun', 'Chennai'),
('C102', 'Priya', 'Madurai'),
('C103', 'Karthik', 'Coimbatore'),
('C104', 'Divya', 'Chennai'),
('C105', 'Manoj', 'Trichy');

INSERT INTO Branch (Branch_Name, Branch_Address)
VALUES
('Chennai', 'Anna Nagar, Chennai'),
('Madurai', 'KK Nagar, Madurai'),
('Coimbatore', 'Gandhipuram, Coimbatore'),
('Trichy', 'Thillai Nagar, Trichy');

INSERT INTO Relationship_Manager (Manager_Name, Branch_ID)
VALUES
('Ravi', 1),
('Kumar', 2),
('Suresh', 3),
('Anand', 4);

INSERT INTO Account
(Account_Number, Customer_ID, Account_Type, Branch_ID,
 Manager_ID, Balance, Opened_Date)
VALUES
('100001', 1, 'Savings', 1, 1, 25000.00, '2026-07-05'),
('100002', 1, 'Current', 2, 2, 50000.00, '2026-07-15'),
('100003', 2, 'Savings', 2, 2, 30000.00, '2026-08-10'),
('100004', 2, 'Fixed Deposit', 1, 1, 75000.00, '2026-08-20'),
('100005', 3, 'Current', 3, 3, 45000.00, '2026-09-05'),
('100006', 4, 'Savings', 1, 1, 60000.00, '2026-09-12'),
('100007', 4, 'Current', 3, 3, 35000.00, '2026-09-18'),
('100008', 5, 'Savings', 4, 4, 20000.00, '2026-07-25');

SELECT * FROM Customer;
SELECT * FROM Branch;
SELECT * FROM Relationship_Manager;
SELECT * FROM Account;