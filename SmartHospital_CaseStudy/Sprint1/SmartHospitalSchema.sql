CREATE DATABASE HealthcareDB;
USE HealthcareDB;

-- Patient Schema
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender VARCHAR(10),
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    BloodGroup VARCHAR(5),
    RegisteredDate DATE
);

-- Clinic Schema
CREATE TABLE Clinic (
    ClinicID INT PRIMARY KEY AUTO_INCREMENT,
    ClinicName VARCHAR(100),
    City VARCHAR(50),
    ContactNumber VARCHAR(20)
);

-- Doctor Schema
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Specialization VARCHAR(80),
    ClinicID INT,
    ConsultationFee DECIMAL(10,2),
    YearsOfExperience INT,

    CHECK (ConsultationFee >= 0),

    FOREIGN KEY (ClinicID)
    REFERENCES Clinic(ClinicID)
);

-- Appointment Schema
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    AppointmentDate TIMESTAMP NOT NULL,
    Status VARCHAR(20) DEFAULT 'Scheduled',
    Reason VARCHAR(200),

    FOREIGN KEY (PatientID)
    REFERENCES Patient(PatientID),

    FOREIGN KEY (DoctorID)
    REFERENCES Doctor(DoctorID)
);

-- Prescription Schema
CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY AUTO_INCREMENT,
    AppointmentID INT,
    MedicineName VARCHAR(100),
    Dosage VARCHAR(50),
    DurationDays INT,

    CHECK (DurationDays > 0),

    FOREIGN KEY (AppointmentID)
    REFERENCES Appointment(AppointmentID)
);


-- Billing Schema
CREATE TABLE Billing (
    BillID INT PRIMARY KEY AUTO_INCREMENT,
    AppointmentID INT,
    Amount DECIMAL(10,2),
    PaymentStatus VARCHAR(20),
    BillDate DATE,

    CHECK (Amount >= 0),

    FOREIGN KEY (AppointmentID)
    REFERENCES Appointment(AppointmentID)
);

SHOW TABLES;

DESC Patient;
DESC Doctor;
DESC Clinic;
DESC Appointment;
DESC Prescription;
DESC Billing;

show databases;

