
CREATE DATABASE HospitalRecords;

USE HospitalRecords;

CREATE TABLE Patient (
    Patient_ID VARCHAR(10) PRIMARY KEY,
    Patient_Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
);

CREATE TABLE Department (
    Department_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    Doctor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Doctor_Name VARCHAR(100) NOT NULL,
    Department_ID INT NOT NULL,

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);

CREATE TABLE Visit (
    Visit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID VARCHAR(10) NOT NULL,
    Doctor_ID INT NOT NULL,
    Visit_Date DATE NOT NULL,
    Diagnosis VARCHAR(200) NOT NULL,
    Prescription VARCHAR(200),
    FOREIGN KEY (Patient_ID)
    REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID)
    REFERENCES Doctor(Doctor_ID),
    CONSTRAINT chk_visit_date
    CHECK (Visit_Date BETWEEN '2000-01-01' AND '2100-12-31')
);

CREATE TABLE Billing (
    Billing_ID INT AUTO_INCREMENT PRIMARY KEY,
    Visit_ID INT NOT NULL UNIQUE,
    Bill_Amount DECIMAL(12,2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    FOREIGN KEY (Visit_ID)
    REFERENCES Visit(Visit_ID),
    CONSTRAINT chk_bill_amount
    CHECK (Bill_Amount >= 0),
    CONSTRAINT chk_billing_status
    CHECK (Status IN ('OPEN', 'PAID', 'CANCELLED'))
);
