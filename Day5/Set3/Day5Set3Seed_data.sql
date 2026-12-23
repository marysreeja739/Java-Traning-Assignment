USE HospitalRecords;

INSERT INTO Patient
(Patient_ID, Patient_Name, Address)
VALUES
('P101', 'Arun', 'Chennai'),
('P102', 'Priya', 'Madurai'),
('P103', 'Karthik', 'Coimbatore'),
('P104', 'Divya', 'Chennai'),
('P105', 'Manoj', 'Trichy'),
('P106', 'Sneha', 'Salem'),
('P107', 'Rahul', 'Madurai'),
('P108', 'Anitha', 'Chennai'),
('P109', 'Vijay', 'Coimbatore'),
('P110', 'Meena', 'Trichy');


INSERT INTO Department (Department_Name)
VALUES
('Cardiology'),
('Neurology'),
('General Medicine'),
('Orthopedics'),
('Dermatology');


INSERT INTO Doctor (Doctor_Name, Department_ID)
VALUES
('Dr. Ravi', 1),
('Dr. Kumar', 2),
('Dr. Meena', 3),
('Dr. Suresh', 4),
('Dr. Anitha', 5),
('Dr. Raj', 1),
('Dr. Priya', 2),
('Dr. Anand', 3),
('Dr. Karthik', 4),
('Dr. Divya', 5);



INSERT INTO Visit
(Patient_ID, Doctor_ID, Visit_Date, Diagnosis, Prescription)
VALUES
('P101', 1, '2026-12-01', 'Heart Checkup', 'ECG'),
('P101', 2, '2026-12-10', 'Headache', 'Tablets'),
('P102', 3, '2026-12-03', 'Fever', 'Paracetamol'),
('P103', 4, '2026-12-05', 'Knee Pain', 'X-Ray'),
('P103', 1, '2026-12-15', 'Chest Pain', 'ECG'),
('P104', 2, '2026-12-08', 'Migraine', 'Pain Relief Tablets'),
('P105', 3, '2026-12-11', 'Cold', 'Syrup'),
('P105', 4, '2026-12-18', 'Back Pain', 'Physiotherapy'),
('P106', 5, '2026-11-05', 'Skin Allergy', 'Skin Cream'),
('P107', 6, '2026-11-12', 'Heart Pain', 'ECG'),
('P108', 7, '2026-10-15', 'Migraine', 'Tablets'),
('P109', 8, '2026-12-20', 'Fever', 'Medicine'),
('P110', 9, '2026-12-22', 'Back Pain', 'X-Ray'),
('P102', 10, '2026-09-10', 'Skin Infection', 'Ointment'),
('P104', 3, '2026-12-23', 'General Checkup', 'Blood Test');



INSERT INTO Billing (Visit_ID, Bill_Amount, Status)
VALUES
(1, 2500.00, 'PAID'),
(2, 800.00, 'PAID'),
(3, 500.00, 'OPEN'),
(4, 1500.00, 'OPEN'),
(5, 3000.00, 'PAID'),
(6, 1200.00, 'PAID'),
(7, 600.00, 'OPEN'),
(8, 2000.00, 'OPEN'),
(9, 900.00, 'PAID'),
(10, 2800.00, 'OPEN'),
(11, 1100.00, 'PAID'),
(12, 700.00, 'OPEN'),
(13, 1600.00, 'OPEN'),
(14, 1000.00, 'PAID'),
(15, 500.00, 'OPEN');
