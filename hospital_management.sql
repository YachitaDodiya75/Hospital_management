-- Hospital Management System 

DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;

SET SQL_SAFE_UPDATES = 0;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    registration_date DATE
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(50),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(50),
    consultation_fee DECIMAL(8,2),
    experience_years INT            
);

CREATE TABLE Appointments (
    appointment_id   INT PRIMARY KEY,
    patient_id       INT,
    doctor_id        INT,
    appointment_date DATE,
    status           VARCHAR(20),   -- Scheduled, Completed, Cancelled
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(100),
    prescription VARCHAR(100),
    treatment_date DATE,
    admission_date DATE,            
    discharge_date DATE,            
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),     
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id)     REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Doctors VALUES
(1, ' Dr. Mehta ', 'Cardiology',  '2353523521', 'mehta@hosp.com', 'Mon,Wed,Fri', 1500, 20),
(2, 'Dr. Iyer', 'Neurology',   '8234234232', 'iyer@hosp.com',  'Tue,Thu', 1200, 10),
(3, 'Dr. Khan', 'Orthopedics', '3284798243', 'khan@hosp.com',  'Mon-Sat', 800,  4),
(4, ' Dr. Verma ', 'Cardiology',  '3114239439','verma@hosp.com', 'Mon,Thu', 1000, 16);

INSERT INTO Departments VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopedics');

INSERT INTO Doctor_Department VALUES
(1, 1), (2, 2), (3, 3), (4, 1);

INSERT INTO Appointments VALUES
(1,  1, 1, '2026-07-05', 'Completed'),
(2,  1, 1, '2026-08-10', 'Completed'),
(3,  1, 2, '2026-09-12', 'Completed'),
(4,  2, 3, '2026-12-20', 'Scheduled'),
(5,  2, 3, '2026-12-22', 'Scheduled'),
(6,  3, 2, '2026-10-10', 'Completed'),
(7,  3, 1, '2026-11-02', 'Completed'),
(8,  4, 3, '2026-11-15', 'Completed'),
(9,  5, 4, '2025-01-15', 'Completed'),
(10, 3, 4, '2026-03-10', 'Cancelled'),
(11, 4, 1, '2026-12-01', 'Scheduled'),
(12, 1, 1, '2026-11-20', 'Completed');

INSERT INTO Billing VALUES
(1, 1, 1,  1500, 'Paid', '2026-07-05'),
(2, 1, 2,  1500, 'Paid','2026-08-10'),
(3, 1, 3,  1200, 'Paid','2026-09-12'),
(4, 3, 6,  1200, 'Paid', '2026-10-10'),
(5, 3, 7,  1500, 'Paid',      '2026-11-02'),
(6, 4, 8,   800, 'Pending',   NULL),
(7, 5, 9,  1000, 'Paid',      '2025-01-15'),
(8, 3, 10, 1000, 'Cancelled', NULL),
(9, 1, 12, 1500, 'Paid',      '2026-11-20');

INSERT INTO Medical_Records VALUES
(1, 1, 1, 'Chest Pain',  'Aspirin',     '2026-07-05', '2026-07-05', '2026-07-08'),
(2, 1, 1, 'Chest Pain',  'Statin',      '2026-08-10', '2026-08-05', NULL),
(3, 1, 2, 'Migraine',    'Painkiller',  '2026-09-12', '2026-09-12', '2026-09-14'),
(4, 1, 1, 'BP High',     'Amlodipine',  '2026-10-01', NULL, NULL),
(5, 1, 1, 'BP High',     'Amlodipine',  '2026-11-01', NULL, NULL),
(6, 1, 1, 'Checkup',     'Vitamins',    '2026-11-20', NULL, NULL),
(7, 3, 2, 'Headache',    'Paracetamol', '2026-10-10', NULL, NULL),
(8, 3, 1, 'Palpitation', 'Beta blocker','2026-11-02', '2026-11-02', '2026-11-06'),
(9, 3, 4, 'Checkup',     'Vitamins',    '2026-03-10', NULL, NULL),
(10,3, 1, 'Checkup',     'Vitamins',    '2026-12-02', NULL, NULL),
(11,4, 3, 'Fracture',    'Calcium',     '2026-11-15', '2026-11-15', '2026-11-20'),
(12,5, 4, 'Chest Pain',  'Aspirin',     '2025-01-15', NULL, NULL);

UPDATE Patients SET address = 'Gandhinagar' WHERE patient_id = 2;


DELETE FROM Billing
WHERE appointment_id IN (
    SELECT appointment_id FROM Appointments
    WHERE status = 'Cancelled'
      AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
);

DELETE FROM Appointments
WHERE status = 'Cancelled'
  AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

SELECT * FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT patient_id, SUM(amount) AS total_paid
FROM Billing
WHERE payment_status = 'Paid'
GROUP BY patient_id
ORDER BY total_paid DESC
LIMIT 5;


SELECT * FROM Doctors WHERE consultation_fee > 1000;

SELECT * FROM Appointments WHERE status = 'Scheduled' AND doctor_id = 3;

SELECT * FROM Doctors
WHERE specialization = 'Cardiology' OR specialization = 'Neurology';

SELECT * FROM Patients
WHERE patient_id NOT IN (
    SELECT patient_id FROM Appointments
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

SELECT * FROM Doctors ORDER BY specialization;

SELECT doctor_id, COUNT(DISTINCT patient_id) AS total_patients
FROM Appointments
GROUP BY doctor_id;

SELECT d.department_name, SUM(b.amount) AS total_revenue
FROM Billing b
JOIN Appointments a      ON b.appointment_id = a.appointment_id
JOIN Doctor_Department dd ON a.doctor_id = dd.doctor_id
JOIN Departments d       ON dd.department_id = d.department_id
WHERE b.payment_status = 'Paid'
GROUP BY d.department_name;

SELECT SUM(amount) AS total_revenue FROM Billing WHERE payment_status = 'Paid';

SELECT doctor_id, COUNT(*) AS total_visits
FROM Appointments
GROUP BY doctor_id
ORDER BY total_visits DESC
LIMIT 1;


SELECT AVG(consultation_fee) AS avg_fee FROM Doctors;

SELECT Doctors.name, Departments.department_name
FROM Doctors
INNER JOIN Doctor_Department ON Doctors.doctor_id = Doctor_Department.doctor_id
INNER JOIN Departments ON Doctor_Department.department_id = Departments.department_id;

SELECT Patients.name, Appointments.appointment_date
FROM Patients
LEFT JOIN Appointments
       ON Patients.patient_id = Appointments.patient_id
      AND Appointments.status = 'Completed';

SELECT Appointments.appointment_id, Appointments.status
FROM Billing
RIGHT JOIN Appointments ON Billing.appointment_id = Appointments.appointment_id
WHERE Billing.invoice_id IS NULL;


SELECT Patients.patient_id, Patients.name
FROM Patients
LEFT JOIN Appointments ON Patients.patient_id = Appointments.patient_id
WHERE Appointments.appointment_id IS NULL
UNION
SELECT Patients.patient_id, Patients.name
FROM Patients
RIGHT JOIN Appointments ON Patients.patient_id = Appointments.patient_id
WHERE Patients.patient_id IS NULL;

SELECT name, consultation_fee FROM Doctors
WHERE consultation_fee > (SELECT AVG(consultation_fee) FROM Doctors);

SELECT name FROM Patients
WHERE patient_id IN (
    SELECT patient_id FROM Billing WHERE payment_status = 'Pending'
);

SELECT name FROM Patients
WHERE patient_id NOT IN (SELECT patient_id FROM Appointments);

SELECT MONTH(appointment_date) AS month_no, COUNT(*) AS total_visits
FROM Appointments
GROUP BY MONTH(appointment_date)
ORDER BY month_no;

SELECT record_id, patient_id,
       DATEDIFF(discharge_date, admission_date) AS stay_days
FROM Medical_Records
WHERE admission_date IS NOT NULL AND discharge_date IS NOT NULL;

SELECT record_id, DATE_FORMAT(treatment_date, '%d-%m-%Y') AS treatment_date
FROM Medical_Records;

SELECT UPPER(name) AS patient_name FROM Patients;

SELECT TRIM(name) AS doctor_name FROM Doctors;

SELECT name, IFNULL(phone_number, 'Not Available') AS phone_number FROM Patients;

SELECT Doctors.name,
       COUNT(DISTINCT Medical_Records.patient_id) AS patients_treated,
       RANK() OVER (ORDER BY COUNT(DISTINCT Medical_Records.patient_id) DESC) AS doctor_rank
FROM Doctors
LEFT JOIN Medical_Records ON Doctors.doctor_id = Medical_Records.doctor_id
GROUP BY Doctors.doctor_id, Doctors.name;

SELECT month_name, monthly_revenue,
       SUM(monthly_revenue) OVER (ORDER BY month_name) AS cumulative_revenue
FROM (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month_name,
           SUM(amount) AS monthly_revenue
    FROM Billing
    WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
) AS monthly_data;

SELECT appointment_id, appointment_date,
       COUNT(*) OVER (ORDER BY appointment_date, appointment_id) AS running_total
FROM Appointments;

SELECT Patients.name,
       COUNT(Medical_Records.record_id) AS total_records,
       CASE
		WHEN COUNT(Medical_Records.record_id) > 5 THEN 'High'
		WHEN COUNT(Medical_Records.record_id) BETWEEN 3 AND 5 THEN 'Medium'
		ELSE 'Low'
       END AS Patient_Risk_Level
FROM Patients
LEFT JOIN Medical_Records ON Patients.patient_id = Medical_Records.patient_id
GROUP BY Patients.patient_id, Patients.name;

SELECT TRIM(name) AS doctor_name, experience_years,
CASE
	WHEN experience_years > 15 THEN 'Senior'
	WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
	ELSE 'Junior'
	END AS doctor_category
FROM Doctors;