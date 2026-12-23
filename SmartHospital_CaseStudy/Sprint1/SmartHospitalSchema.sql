CREATE DATABASE SmartHospitalDB;
USE SmartHospitalDB;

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

/*Output:
mysql> show tables;
+------------------------+
| Tables_in_healthcaredb |
+------------------------+
| appointment            |
| billing                |
| clinic                 |
| doctor                 |
| patient                |
| prescription           |
+------------------------+
6 rows in set (0.02 sec)

mysql> desc patient;
+----------------+--------------+------+-----+---------+----------------+
| Field          | Type         | Null | Key | Default | Extra          |
+----------------+--------------+------+-----+---------+----------------+
| PatientID      | int          | NO   | PRI | NULL    | auto_increment |
| FirstName      | varchar(50)  | NO   |     | NULL    |                |
| LastName       | varchar(50)  | NO   |     | NULL    |                |
| DateOfBirth    | date         | NO   |     | NULL    |                |
| Gender         | varchar(10)  | YES  |     | NULL    |                |
| Phone          | varchar(20)  | YES  |     | NULL    |                |
| Email          | varchar(100) | YES  | UNI | NULL    |                |
| BloodGroup     | varchar(5)   | YES  |     | NULL    |                |
| RegisteredDate | date         | YES  |     | NULL    |                |
+----------------+--------------+------+-----+---------+----------------+
9 rows in set (0.01 sec)

mysql> desc doctor;
+-------------------+---------------+------+-----+---------+----------------+
| Field             | Type          | Null | Key | Default | Extra          |
+-------------------+---------------+------+-----+---------+----------------+
| DoctorID          | int           | NO   | PRI | NULL    | auto_increment |
| FirstName         | varchar(50)   | NO   |     | NULL    |                |
| LastName          | varchar(50)   | NO   |     | NULL    |                |
| Specialization    | varchar(80)   | YES  |     | NULL    |                |
| ClinicID          | int           | YES  | MUL | NULL    |                |
| ConsultationFee   | decimal(10,2) | YES  |     | NULL    |                |
| YearsOfExperience | int           | YES  |     | NULL    |                |
+-------------------+---------------+------+-----+---------+----------------+
7 rows in set (0.00 sec)

mysql> desc billing;
+---------------+---------------+------+-----+---------+----------------+
| Field         | Type          | Null | Key | Default | Extra          |
+---------------+---------------+------+-----+---------+----------------+
| BillID        | int           | NO   | PRI | NULL    | auto_increment |
| AppointmentID | int           | YES  | MUL | NULL    |                |
| Amount        | decimal(10,2) | YES  |     | NULL    |                |
| PaymentStatus | varchar(20)   | YES  |     | NULL    |                |
| BillDate      | date          | YES  |     | NULL    |                |
+---------------+---------------+------+-----+---------+----------------+
5 rows in set (0.00 sec)

mysql> desc appointment;
+-----------------+--------------+------+-----+-----------+----------------+
| Field           | Type         | Null | Key | Default   | Extra          |
+-----------------+--------------+------+-----+-----------+----------------+
| AppointmentID   | int          | NO   | PRI | NULL      | auto_increment |
| PatientID       | int          | YES  | MUL | NULL      |                |
| DoctorID        | int          | YES  | MUL | NULL      |                |
| AppointmentDate | timestamp    | NO   |     | NULL      |                |
| Status          | varchar(20)  | YES  |     | Scheduled |                |
| Reason          | varchar(200) | YES  |     | NULL      |                |
+-----------------+--------------+------+-----+-----------+----------------+
6 rows in set (0.00 sec)

mysql> desc prescription;
+----------------+--------------+------+-----+---------+----------------+
| Field          | Type         | Null | Key | Default | Extra          |
+----------------+--------------+------+-----+---------+----------------+
| PrescriptionID | int          | NO   | PRI | NULL    | auto_increment |
| AppointmentID  | int          | YES  | MUL | NULL    |                |
| MedicineName   | varchar(100) | YES  |     | NULL    |                |
| Dosage         | varchar(50)  | YES  |     | NULL    |                |
| DurationDays   | int          | YES  |     | NULL    |                |
+----------------+--------------+------+-----+---------+----------------+
5 rows in set (0.00 sec)

mysql> desc clinic;
+---------------+--------------+------+-----+---------+----------------+
| Field         | Type         | Null | Key | Default | Extra          |
+---------------+--------------+------+-----+---------+----------------+
| ClinicID      | int          | NO   | PRI | NULL    | auto_increment |
| ClinicName    | varchar(100) | YES  |     | NULL    |                |
| City          | varchar(50)  | YES  |     | NULL    |                |
| ContactNumber | varchar(20)  | YES  |     | NULL    |                |
+---------------+--------------+------+-----+---------+----------------+
4 rows in set (0.01 sec)

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| companydb          |
| companydbs         |
| smarthospitaldb    |
| hexawaredb         |
| information_schema |
| learntrackdb       |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
9 rows in set (0.02 sec)*/

