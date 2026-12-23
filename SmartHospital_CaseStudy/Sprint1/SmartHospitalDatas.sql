
-- USE SmartHospitalDB;
USE HealthCareDB;

-- 1. INSERT INTO CLINIC
INSERT INTO Clinic (ClinicName, City, ContactNumber) VALUES
('City Care Clinic','Chennai','9876543210'),
('Apollo Clinic','Madurai','9876543211'),
('Sunrise Medical Center','Coimbatore','9876543212'),
('Green Life Clinic','Trichy','9876543213'),
('Royal Health Center','Salem','9876543214'),
('Global Clinic','Vellore','9876543215'),
('Hope Medical Center','Erode','9876543216'),
('Life Care Clinic','Tirunelveli','9876543217'),
('Prime Health Clinic','Thanjavur','9876543218'),
('Wellness Clinic','Chennai','9876543219'),
('Star Medical Center','Madurai','9876543220'),
('Care Plus Clinic','Coimbatore','9876543221'),
('New Life Hospital','Trichy','9876543222'),
('Health First Clinic','Salem','9876543223'),
('Medicare Center','Vellore','9876543224'),
('Bright Health Clinic','Erode','9876543225'),
('Trust Medical Center','Tiruppur','9876543226'),
('Family Care Clinic','Theni','9876543227'),
('Metro Health Center','Dindigul','9876543228'),
('Peace Medical Clinic','Karur','9876543229'),
('Victory Clinic','Chennai','9876543230'),
('Healing Hands Center','Madurai','9876543231'),
('Well Care Clinic','Coimbatore','9876543232'),
('National Medical Center','Trichy','9876543233'),
('Health Point Clinic','Salem','9876543234');


-- 2. INSERT INTO PATIENT
INSERT INTO Patient
(FirstName,LastName,DateOfBirth,Gender,Phone,Email,BloodGroup,RegisteredDate)
VALUES
('Arun','Kumar','2000-05-12','Male','9000000001','arun@gmail.com','O+','2026-01-01'),
('Priya','Sharma','1999-08-20','Female','9000000002','priya@gmail.com','A+','2026-01-02'),
('Rahul','Raj','1998-03-15','Male','9000000003','rahul@gmail.com','B+','2026-01-03'),
('Divya','Suresh','2001-11-25','Female','9000000004','divya@gmail.com','AB+','2026-01-04'),
('Karthik','Ravi','1997-06-10','Male','9000000005','karthik@gmail.com','O-','2026-01-05'),
('Sneha','Devi','2002-02-18','Female','9000000006','sneha@gmail.com','A-','2026-01-06'),
('Vijay','Anand','1996-09-09','Male','9000000007','vijay@gmail.com','B-','2026-01-07'),
('Meena','Lakshmi','2000-12-30','Female','9000000008','meena@gmail.com','O+','2026-01-08'),
('Ajay','Mohan','1995-04-22','Male','9000000009','ajay@gmail.com','AB-','2026-01-09'),
('Kavya','Priya','2001-07-14','Female','9000000010','kavya@gmail.com','A+','2026-01-10'),
('Surya','Prakash','1999-01-05','Male','9000000011','surya@gmail.com','B+','2026-01-11'),
('Anitha','Ramesh','1998-10-19','Female','9000000012','anitha@gmail.com','O+','2026-01-12'),
('Manoj','Kumar','1997-05-27','Male','9000000013','manoj@gmail.com','A-','2026-01-13'),
('Nithya','Bala','2002-03-08','Female','9000000014','nithya@gmail.com','B-','2026-01-14'),
('Sanjay','Raj','1996-08-16','Male','9000000015','sanjay@gmail.com','O-','2026-01-15'),
('Ramya','Devi','2000-06-21','Female','9000000016','ramya@gmail.com','AB+','2026-01-16'),
('Praveen','Kumar','1995-02-11','Male','9000000017','praveen@gmail.com','A+','2026-01-17'),
('Harini','Suresh','2001-09-17','Female','9000000018','harini@gmail.com','O+','2026-01-18'),
('Dinesh','Babu','1998-12-03','Male','9000000019','dinesh@gmail.com','B+','2026-01-19'),
('Pooja','Ravi','1999-04-28','Female','9000000020','pooja@gmail.com','AB-','2026-01-20'),
('Gokul','Raj','1997-07-07','Male','9000000021','gokul@gmail.com','O+','2026-01-21'),
('Aishwarya','Mohan','2002-01-13','Female','9000000022','aishwarya@gmail.com','A+','2026-01-22'),
('Bharath','Anand','1996-11-23','Male','9000000023','bharath@gmail.com','B-','2026-01-23'),
('Keerthana','Devi','2000-08-05','Female','9000000024','keerthana@gmail.com','O-','2026-01-24'),
('Mithun','Kumar','1998-05-30','Male','9000000025','mithun@gmail.com','AB+','2026-01-25');


-- 3. INSERT INTO DOCTOR
INSERT INTO Doctor
(FirstName,LastName,Specialization,ClinicID,ConsultationFee,YearsOfExperience)
VALUES
('Ramesh','Kumar','Cardiology',1,800,15),
('Lakshmi','Devi','Dermatology',2,600,10),
('Suresh','Raj','Neurology',3,1000,18),
('Priya','Anand','Pediatrics',4,500,8),
('Arun','Mohan','Orthopedics',5,700,12),
('Divya','Ravi','Gynecology',6,750,11),
('Vijay','Kumar','Cardiology',7,900,14),
('Meena','Devi','Dermatology',8,550,7),
('Ajay','Raj','Neurology',9,1100,20),
('Kavitha','Suresh','Pediatrics',10,450,6),
('Surya','Anand','Orthopedics',11,650,9),
('Anitha','Mohan','Gynecology',12,800,13),
('Manoj','Ravi','Cardiology',13,950,16),
('Nithya','Kumar','Dermatology',14,600,8),
('Sanjay','Devi','Neurology',15,1200,21),
('Ramya','Raj','Pediatrics',16,500,5),
('Praveen','Anand','Orthopedics',17,700,10),
('Harini','Mohan','Gynecology',18,850,12),
('Dinesh','Ravi','Cardiology',19,1000,17),
('Pooja','Kumar','Dermatology',20,650,9),
('Gokul','Devi','Neurology',21,1150,19),
('Aishwarya','Raj','Pediatrics',22,550,7),
('Bharath','Anand','Orthopedics',23,750,11),
('Keerthana','Mohan','Gynecology',24,900,14),
('Mithun','Ravi','Cardiology',25,1050,18);


-- 4. INSERT INTO APPOINTMENT
INSERT INTO Appointment
(PatientID,DoctorID,AppointmentDate,Status,Reason)
VALUES
(1,1,'2026-02-01 09:00:00','Completed','Chest pain'),
(2,2,'2026-02-02 10:00:00','Completed','Skin allergy'),
(3,3,'2026-02-03 11:00:00','Completed','Headache'),
(4,4,'2026-02-04 09:30:00','Completed','Child fever'),
(5,5,'2026-02-05 10:30:00','Completed','Knee pain'),
(6,6,'2026-02-06 11:30:00','Completed','Regular checkup'),
(7,7,'2026-02-07 09:00:00','Completed','Heart checkup'),
(8,8,'2026-02-08 10:00:00','Completed','Skin infection'),
(9,9,'2026-02-09 11:00:00','Completed','Migraine'),
(10,10,'2026-02-10 09:30:00','Completed','Child vaccination'),
(11,11,'2026-02-11 10:30:00','Completed','Back pain'),
(12,12,'2026-02-12 11:30:00','Completed','Women health checkup'),
(13,13,'2026-02-13 09:00:00','Completed','Blood pressure'),
(14,14,'2026-02-14 10:00:00','Completed','Acne problem'),
(15,15,'2026-02-15 11:00:00','Completed','Nerve pain'),
(16,16,'2026-02-16 09:30:00','Completed','Child cold'),
(17,17,'2026-02-17 10:30:00','Completed','Bone pain'),
(18,18,'2026-02-18 11:30:00','Completed','Pregnancy checkup'),
(19,19,'2026-02-19 09:00:00','Completed','Heart pain'),
(20,20,'2026-02-20 10:00:00','Completed','Skin rash'),
(21,21,'2026-02-21 11:00:00','Scheduled','Headache'),
(22,22,'2026-02-22 09:30:00','Scheduled','Child fever'),
(23,23,'2026-02-23 10:30:00','Scheduled','Joint pain'),
(24,24,'2026-02-24 11:30:00','Scheduled','Health checkup'),
(25,25,'2026-02-25 09:00:00','Scheduled','Heart checkup');


-- 5. INSERT INTO PRESCRIPTION
INSERT INTO Prescription
(AppointmentID,MedicineName,Dosage,DurationDays)
VALUES
(1,'Aspirin','75 mg daily',5),
(2,'Cetirizine','10 mg daily',7),
(3,'Paracetamol','500 mg twice daily',3),
(4,'Calpol','250 mg twice daily',3),
(5,'Ibuprofen','400 mg daily',5),
(6,'Vitamin D','1000 IU daily',30),
(7,'Atorvastatin','10 mg daily',15),
(8,'Clotrimazole','Apply twice daily',7),
(9,'Sumatriptan','50 mg when required',3),
(10,'Vitamin C','500 mg daily',10),
(11,'Diclofenac','50 mg twice daily',5),
(12,'Folic Acid','5 mg daily',30),
(13,'Amlodipine','5 mg daily',30),
(14,'Benzoyl Peroxide','Apply once daily',10),
(15,'Gabapentin','100 mg daily',7),
(16,'Paracetamol','250 mg twice daily',3),
(17,'Calcium Tablets','500 mg daily',30),
(18,'Iron Tablets','100 mg daily',30),
(19,'Metoprolol','25 mg daily',15),
(20,'Hydrocortisone','Apply twice daily',5),
(21,'Paracetamol','500 mg daily',3),
(22,'Cetirizine','5 mg daily',5),
(23,'Calcium Tablets','500 mg daily',15),
(24,'Multivitamin','One tablet daily',30),
(25,'Aspirin','75 mg daily',10);


-- 6. INSERT INTO BILLING
INSERT INTO Billing
(AppointmentID,Amount,PaymentStatus,BillDate)
VALUES
(1,800,'Paid','2026-02-01'),
(2,600,'Paid','2026-02-02'),
(3,1000,'Paid','2026-02-03'),
(4,500,'Paid','2026-02-04'),
(5,700,'Paid','2026-02-05'),
(6,750,'Paid','2026-02-06'),
(7,900,'Paid','2026-02-07'),
(8,550,'Paid','2026-02-08'),
(9,1100,'Paid','2026-02-09'),
(10,450,'Paid','2026-02-10'),
(11,650,'Paid','2026-02-11'),
(12,800,'Paid','2026-02-12'),
(13,950,'Paid','2026-02-13'),
(14,600,'Paid','2026-02-14'),
(15,1200,'Paid','2026-02-15'),
(16,500,'Paid','2026-02-16'),
(17,700,'Paid','2026-02-17'),
(18,850,'Paid','2026-02-18'),
(19,1000,'Paid','2026-02-19'),
(20,650,'Paid','2026-02-20'),
(21,1150,'Pending','2026-02-21'),
(22,550,'Pending','2026-02-22'),
(23,750,'Pending','2026-02-23'),
(24,900,'Pending','2026-02-24'),
(25,1050,'Pending','2026-02-25');


-- 7. CHECK RECORD COUNTS
SELECT COUNT(*) AS TotalClinics FROM Clinic;
SELECT COUNT(*) AS TotalPatients FROM Patient;
SELECT COUNT(*) AS TotalDoctors FROM Doctor;
SELECT COUNT(*) AS TotalAppointments FROM Appointment;
SELECT COUNT(*) AS TotalPrescriptions FROM Prescription;
SELECT COUNT(*) AS TotalBills FROM Billing;
