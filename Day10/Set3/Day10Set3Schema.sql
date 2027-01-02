CREATE DATABASE HospitalDB;

USE HospitalDB;

CREATE TABLE ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL,
    bed_capacity INT NOT NULL,
    occupied_beds INT NOT NULL DEFAULT 0
);


CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);


CREATE TABLE admission (
    admission_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    ward_id INT NOT NULL,
    admission_date DATETIME NOT NULL,
    discharge_date DATETIME,
    admission_status VARCHAR(20) DEFAULT 'Admitted',
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    FOREIGN KEY (ward_id)
        REFERENCES ward(ward_id)
);


CREATE TABLE admission_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_id INT,
    patient_id INT,
    ward_id INT,
    operation_type VARCHAR(20),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at DATETIME
);


INSERT INTO ward
(ward_id, ward_name, bed_capacity, occupied_beds)
VALUES
(1, 'General Ward', 5, 2),
(2, 'ICU Ward', 3, 2),
(3, 'Emergency Ward', 4, 1),
(4, 'Children Ward', 2, 2),
(5, 'Maternity Ward', 6, 3);


INSERT INTO patient
(patient_id, patient_name, age, gender, phone)
VALUES
(101, 'Arun', 35, 'Male', '9876543210'),
(102, 'Priya', 28, 'Female', '9876543211'),
(103, 'Kumar', 45, 'Male', '9876543212'),
(104, 'Divya', 30, 'Female', '9876543213'),
(105, 'Rahul', 50, 'Male', '9876543214'),
(106, 'Sneha', 25, 'Female', '9876543215'),
(107, 'John', 60, 'Male', '9876543216'),
(108, 'Meena', 40, 'Female', '9876543217'),
(109, 'David', 55, 'Male', '9876543218'),
(110, 'Anu', 32, 'Female', '9876543219');


INSERT INTO admission
(admission_id, patient_id, ward_id,
 admission_date, discharge_date, admission_status)
VALUES
(1, 101, 1, '2027-01-01 09:00:00', NULL, 'Admitted'),
(2, 102, 1, '2027-01-01 10:00:00', NULL, 'Admitted'),
(3, 103, 2, '2027-01-01 11:00:00', NULL, 'Admitted'),
(4, 104, 2, '2027-01-01 12:00:00', NULL, 'Admitted'),
(5, 105, 3, '2027-01-01 13:00:00', NULL, 'Admitted'),
(6, 106, 4, '2027-01-01 14:00:00', NULL, 'Admitted'),
(7, 107, 4, '2027-01-01 15:00:00', NULL, 'Admitted'),
(8, 108, 5, '2027-01-01 16:00:00', NULL, 'Admitted');


SELECT * FROM ward;

SELECT * FROM patient;

SELECT * FROM admission;

SELECT * FROM admission_audit;