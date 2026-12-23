
CREATE DATABASE BankBranchAccounts;
USE BankBranchAccounts;


CREATE TABLE Customer (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_Code VARCHAR(10) NOT NULL UNIQUE,
    Customer_Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
) ;


CREATE TABLE Branch (
    Branch_ID INT AUTO_INCREMENT PRIMARY KEY,
    Branch_Name VARCHAR(100) NOT NULL UNIQUE,
    Branch_Address VARCHAR(200) NOT NULL
);


CREATE TABLE Relationship_Manager (
    Manager_ID INT AUTO_INCREMENT PRIMARY KEY,
    Manager_Name VARCHAR(100) NOT NULL,
    Branch_ID INT NOT NULL,
    FOREIGN KEY (Branch_ID)
    REFERENCES Branch(Branch_ID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE Account (
    Account_ID INT AUTO_INCREMENT PRIMARY KEY,
    Account_Number VARCHAR(20) NOT NULL UNIQUE,
    Customer_ID INT NOT NULL,
    Account_Type VARCHAR(30) NOT NULL,
    Branch_ID INT NOT NULL,
    Manager_ID INT NOT NULL,
    Balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    Opened_Date DATE NOT NULL,
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer(Customer_ID),
    FOREIGN KEY (Branch_ID)
    REFERENCES Branch(Branch_ID),
    FOREIGN KEY (Manager_ID)
    REFERENCES Relationship_Manager(Manager_ID),
    CHECK (Balance >= 0),
    CHECK (Account_Type IN('Savings', 'Current', 'Fixed Deposit'))
);
SHOW DATABASES;

USE BankBranchAccounts;

SHOW TABLES;

DESC Customer;
DESC Branch;
DESC Relationship_Manager;
DESC Account;

SHOW CREATE TABLE Account;
