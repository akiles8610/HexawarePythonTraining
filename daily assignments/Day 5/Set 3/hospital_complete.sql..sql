
-- =============================================
-- SET 3: HOSPITAL PATIENT RECORDS AND CLINICAL NOTES
-- MICROSOFT SQL SERVER VERSION
-- =============================================

-- TASK 1: CREATE DATABASE

IF DB_ID('HospitalDB') IS NULL
BEGIN
    CREATE DATABASE HospitalDB;
END;
GO

USE HospitalDB;
GO

-- =============================================
-- TASK 2: CREATE TABLES
-- =============================================

CREATE TABLE Patient (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE Department (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,

    CONSTRAINT fk_doctor_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);

CREATE TABLE Visit (
    VisitID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Diagnosis VARCHAR(255) NOT NULL,
    Prescription VARCHAR(255),
    Status VARCHAR(20) NOT NULL DEFAULT 'Open',

    CONSTRAINT chk_visit_date
        CHECK (VisitDate >= '1900-01-01'),

    CONSTRAINT fk_visit_patient
        FOREIGN KEY (PatientID)
        REFERENCES Patient(PatientID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    CONSTRAINT fk_visit_doctor
        FOREIGN KEY (DoctorID)
        REFERENCES Doctor(DoctorID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);

CREATE TABLE Billing (
    BillingID INT IDENTITY(1,1) PRIMARY KEY,
    VisitID INT NOT NULL UNIQUE,
    BillAmount DECIMAL(12,2) NOT NULL,

    CONSTRAINT chk_bill_amount
        CHECK (BillAmount >= 0),

    CONSTRAINT fk_billing_visit
        FOREIGN KEY (VisitID)
        REFERENCES Visit(VisitID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);

-- =============================================
-- TASK 3: ALTER TABLE OPERATIONS
-- =============================================

-- Add insurance_id column

ALTER TABLE Patient
ADD insurance_id VARCHAR(30);

-- Rename Billing table to Invoice

EXEC sp_rename 'Billing', 'Invoice';

-- Drop the visit date constraint

ALTER TABLE Visit
DROP CONSTRAINT chk_visit_date;

-- Verify ALTER operations

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

EXEC sp_help 'Patient';

EXEC sp_help 'Invoice';

-- =============================================
-- TASK 4: INSERT SAMPLE RECORDS
-- =============================================

-- Insert departments

INSERT INTO Department (DepartmentName)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Dermatology');

-- Insert doctors

INSERT INTO Doctor (DoctorName, DepartmentID)
VALUES
('Dr. Ravi', 1),
('Dr. Kumar', 2),
('Dr. Priya', 3),
('Dr. Suresh', 4);

-- Insert patients

INSERT INTO Patient (PatientName, Address, insurance_id)
VALUES
('Arun', 'Coimbatore', 'INS1001'),
('Priya', 'Chennai', 'INS1002'),
('Kumar', 'Udumalpet', 'INS1003'),
('Divya', 'Tiruppur', 'INS1004'),
('Rahul', 'Pollachi', 'INS1005');

-- Insert visits

INSERT INTO Visit
(PatientID, DoctorID, VisitDate, Diagnosis, Prescription)
VALUES
(1, 1, '2026-12-01', 'Fever', 'Medicine A'),
(2, 2, '2026-12-05', 'Migraine', 'Medicine B'),
(1, 1, '2026-12-10', 'Chest Pain', 'Medicine C'),
(3, 3, '2026-11-15', 'Knee Pain', 'Medicine D'),
(4, 4, '2026-12-12', 'Skin Allergy', 'Medicine E'),
(5, 2, '2026-10-20', 'Headache', 'Medicine F');

-- Insert billing records

INSERT INTO Invoice (VisitID, BillAmount)
VALUES
(1, 1500.00),
(2, 2000.00),
(3, 2500.00),
(4, 1000.00),
(5, 1800.00),
(6, 1200.00);

-- Verify inserted records

SELECT * FROM Patient;
SELECT * FROM Department;
SELECT * FROM Doctor;
SELECT * FROM Visit;
SELECT * FROM Invoice;

-- =============================================
-- TASK 5: UPDATE OPERATION
-- =============================================

UPDATE Patient
SET Address = 'Chennai'
WHERE PatientID = 1;

-- Verify update

SELECT * FROM Patient
WHERE PatientID = 1;

-- =============================================
-- TASK 6: DELETE OPERATION
-- =============================================

-- Delete a visit without an invoice

INSERT INTO Visit
(PatientID, DoctorID, VisitDate, Diagnosis, Prescription)
VALUES
(3, 3, '2026-12-15', 'Back Pain', 'Medicine G');

DELETE FROM Visit
WHERE VisitID = 7;

-- Verify deletion

SELECT * FROM Visit
WHERE VisitID = 7;

-- =============================================
-- TASK 7: WHERE CONDITION
-- PATIENTS VISITED IN DECEMBER 2026
-- =============================================

SELECT
    p.PatientID,
    p.PatientName,
    v.VisitDate,
    v.Diagnosis
FROM Patient p
JOIN Visit v
ON p.PatientID = v.PatientID
WHERE v.VisitDate >= '2026-12-01'
AND v.VisitDate < '2027-01-01';

-- =============================================
-- TASK 8: WHERE AND LIKE
-- DOCTORS OF CARDIOLOGY
-- =============================================

SELECT
    d.DoctorID,
    d.DoctorName,
    dep.DepartmentName
FROM Doctor d
JOIN Department dep
ON d.DepartmentID = dep.DepartmentID
WHERE dep.DepartmentName LIKE '%Cardiology%';

-- =============================================
-- TASK 9: LIKE
-- FIND DOCTORS WHOSE NAME STARTS WITH DR. R
-- =============================================

SELECT *
FROM Doctor
WHERE DoctorName LIKE 'Dr. R%';

-- =============================================
-- TASK 10: DISPLAY PATIENT VISIT AND BILL DETAILS
-- =============================================

SELECT
    p.PatientName,
    d.DoctorName,
    dep.DepartmentName,
    v.VisitDate,
    v.Diagnosis,
    v.Status,
    i.BillAmount
FROM Patient p
JOIN Visit v
ON p.PatientID = v.PatientID
JOIN Doctor d
ON v.DoctorID = d.DoctorID
JOIN Department dep
ON d.DepartmentID = dep.DepartmentID
LEFT JOIN Invoice i
ON v.VisitID = i.VisitID;

-- =============================================
-- FINAL VERIFICATION
-- =============================================

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT * FROM Patient;
SELECT * FROM Department;
SELECT * FROM Doctor;
SELECT * FROM Visit;
SELECT * FROM Invoice;

-- =============================================
-- END OF HOSPITAL DATABASE
-- =============================================
