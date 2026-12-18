🏥 Hospital Management System

📌 About the Project

The Hospital Management System is a SQL-based database project designed to manage hospital operations efficiently.
It stores and manages information about patients, doctors, appointments, medical records, billing, and departments.
The project demonstrates practical SQL concepts, including database creation, table relationships, joins, subqueries, aggregate functions, and window functions.

🎯 Project Objectives

Manage hospital and patient information.
Maintain doctor details and specializations.
Track patient appointments.
Store medical records and treatments.
Manage billing and payment status.
Analyze hospital revenue and doctor performance.

🛠️ Technologies Used

MySQL
SQL
MySQL Workbench

🗂️ Database Structure

Database Name: hospital_db
The project contains 7 tables:
Table Name
Description
Patients
Patient personal information
Doctors
Doctor details and specialization
Appointments
Patient appointment information
Medical_Records
Diagnosis and treatment details
Billing
Invoice and payment information
Departments
Hospital departments
Doctor_Department
Doctor and department relationships

✨ Key Features

Patient Management
Doctor Management
Appointment Management
Medical Records Management
Billing and Payment Tracking
Department Management
Hospital Revenue Analysis
Doctor Performance Analysis

📚 SQL Concepts Covered

1. Database Commands
CREATE DATABASE
DROP DATABASE
USE
CREATE TABLE

2. Data Manipulation
INSERT
UPDATE
DELETE

3. Data Retrieval

SELECT
WHERE
DISTINCT
ORDER BY
GROUP BY
HAVING
LIMIT

4. SQL Operators

AND
OR
NOT
IN
BETWEEN
IS NULL

5. SQL Joins

INNER JOIN
LEFT JOIN
RIGHT JOIN
UNION

6. Aggregate Functions

COUNT()
SUM()
AVG()

7. Date Functions

CURDATE()
DATE_SUB()
DATEDIFF()
MONTH()
DATE_FORMAT()

8. String Functions

UPPER()
TRIM()
IFNULL()

9. Advanced SQL

Subquerie
CASE Statements
RANK()
OVER()
Window Functions
Running Total

Cumulative Revenue

💻 Example SQL Queries

1. Find doctors with consultation fees above 1000

SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

2. Calculate total hospital revenue

SELECT SUM(amount) AS total_revenue
FROM Billing
WHERE payment_status = 'Paid';

3. Find the average consultation fee

SELECT AVG(consultation_fee) AS avg_fee
FROM Doctors;

4. Find the top doctor by total appointments

SELECT doctor_id,
       COUNT(*) AS total_visits
FROM Appointments
GROUP BY doctor_id
ORDER BY total_visits DESC
LIMIT 1;

5. Display doctors and their departments

SELECT Doctors.name,
       Departments.department_name
FROM Doctors
INNER JOIN Doctor_Department
ON Doctors.doctor_id = Doctor_Department.doctor_id
INNER JOIN Departments
ON Doctor_Department.department_id =
   Departments.department_id;

⚙️ How to Run the Project

Install MySQL or MySQL Workbench.

Open MySQL Workbench.

Create a new SQL query tab.

Copy the code from hospital_management.sql.

Execute the SQL script.

Explore the database tables and run individual queries.

📊 Learning Outcomes

Through this project, we learned:

How to design a relational database.

How to create tables with primary and foreign keys.

How to insert, update, and delete records.

How to retrieve information using SQL queries.

How to perform joins and subqueries.

How to analyze data using aggregate and window functions.

🚀 Future Improvements

Add a hospital staff management module.

Develop a graphical user interface.

Add patient registration functionality.

Generate automated billing reports.

Build a dashboard for hospital analytics.

👩‍💻 Project Information

Project Name: Hospital Management System
Project Type: Database Management System
Database: MySQL
Language: SQL
