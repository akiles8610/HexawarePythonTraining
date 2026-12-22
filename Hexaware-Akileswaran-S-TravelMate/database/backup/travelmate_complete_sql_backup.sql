CREATE DATABASE IF NOT EXISTS TravelMateDB;
USE TravelMateDB;
SHOW DATABASES;

USE TravelMateDB;

CREATE TABLE Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    PassportNumber VARCHAR(30)
);

CREATE TABLE Flight (
    FlightID INT AUTO_INCREMENT PRIMARY KEY,
    FlightNumber VARCHAR(20),
    Origin VARCHAR(50),
    Destination VARCHAR(50),
    DepartureTime TIMESTAMP,
    SeatsAvailable INT CHECK (SeatsAvailable >= 0),
    Price DECIMAL(10,2)
);

CREATE TABLE Hotel (
    HotelID INT AUTO_INCREMENT PRIMARY KEY,
    HotelName VARCHAR(100),
    City VARCHAR(50),
    RoomsAvailable INT CHECK (RoomsAvailable >= 0),
    PricePerNight DECIMAL(10,2)
);

CREATE TABLE Tour (
    TourID INT AUTO_INCREMENT PRIMARY KEY,
    TourName VARCHAR(100),
    City VARCHAR(50),
    SlotsAvailable INT CHECK (SlotsAvailable >= 0),
    Price DECIMAL(10,2)
);

CREATE TABLE Booking (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    BookingDate DATE,
    BookingType VARCHAR(20),
    ReferenceID INT,
    Status VARCHAR(20) DEFAULT 'Confirmed',
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Payment (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    BookingID INT,
    AmountPaid DECIMAL(10,2),
    PaymentDate DATE,
    Method VARCHAR(30),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);

show tables;

DESCRIBE Customer;
DESCRIBE Flight;
DESCRIBE Hotel;
DESCRIBE Tour;
DESCRIBE Booking;
DESCRIBE Payment;


INSERT INTO Customer (FirstName, LastName, Email, PassportNumber) VALUES
('Arun', 'Kumar', 'arun@gmail.com', 'P10001'),
('Bala', 'Krishnan', 'bala@gmail.com', 'P10002'),
('Charan', 'Raj', 'charan@gmail.com', 'P10003'),
('Divya', 'Sharma', 'divya@gmail.com', 'P10004'),
('Elan', 'Kumar', 'elan@gmail.com', 'P10005'),
('Farhan', 'Ali', 'farhan@gmail.com', 'P10006'),
('Gokul', 'Raj', 'gokul@gmail.com', 'P10007'),
('Hari', 'Prasad', 'hari@gmail.com', 'P10008'),
('Isha', 'Devi', 'isha@gmail.com', 'P10009'),
('John', 'Peter', 'john@gmail.com', 'P10010');

SELECT * FROM Customer;

INSERT INTO Flight (FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price) VALUES
('AI101', 'Chennai', 'Delhi', '2027-01-10 08:00:00', 50, 5500.00),
('AI102', 'Delhi', 'Mumbai', '2027-01-11 10:30:00', 40, 4500.00),
('6E201', 'Chennai', 'Bangalore', '2027-01-12 06:00:00', 35, 2500.00),
('6E202', 'Coimbatore', 'Chennai', '2027-01-13 14:00:00', 45, 2200.00),
('SG301', 'Mumbai', 'Goa', '2027-01-14 09:00:00', 30, 3200.00),
('AI103', 'Bangalore', 'Hyderabad', '2027-01-15 11:00:00', 25, 2800.00),
('6E203', 'Delhi', 'Kolkata', '2027-01-16 07:30:00', 60, 4000.00),
('SG302', 'Chennai', 'Pune', '2027-01-17 16:00:00', 20, 3800.00),
('AI104', 'Hyderabad', 'Delhi', '2027-01-18 13:00:00', 55, 5000.00),
('6E204', 'Kochi', 'Chennai', '2027-01-19 18:00:00', 40, 3000.00);

SELECT * FROM Flight;	

INSERT INTO Hotel (HotelName, City, RoomsAvailable, PricePerNight) VALUES
('Grand Palace', 'Chennai', 20, 3500.00),
('Royal Residency', 'Bangalore', 15, 2800.00),
('Sea View Resort', 'Goa', 25, 5000.00),
('City Comfort', 'Mumbai', 30, 3200.00),
('Green Valley', 'Ooty', 12, 4000.00),
('Sunrise Hotel', 'Delhi', 18, 3000.00),
('Mountain View', 'Kodaikanal', 10, 4500.00),
('Lake Resort', 'Udaipur', 22, 5500.00),
('Palm Stay', 'Kochi', 16, 2700.00),
('Skyline Hotel', 'Hyderabad', 28, 3800.00);
SELECT * FROM Hotel;

INSERT INTO Tour (TourName, City, SlotsAvailable, Price) VALUES
('City Heritage Tour', 'Chennai', 20, 1500.00),
('Palace Tour', 'Mysore', 15, 2000.00),
('Beach Adventure', 'Goa', 25, 3000.00),
('Hill Station Tour', 'Ooty', 18, 2500.00),
('Temple Tour', 'Madurai', 30, 1200.00),
('Backwater Tour', 'Alleppey', 12, 3500.00),
('Mountain Trekking', 'Manali', 10, 4500.00),
('Desert Safari', 'Jaipur', 22, 2800.00),
('Waterfall Tour', 'Kodaikanal', 16, 1800.00),
('Wildlife Safari', 'Coorg', 14, 3200.00);

SELECT * FROM Tour;

INSERT INTO Booking (CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount) VALUES
(1, '2026-12-19', 'Flight', 1, 5500.00),
(2, '2026-12-19', 'Hotel', 2, 5600.00),
(3, '2026-12-19', 'Tour', 3, 3000.00),
(4, '2026-12-19', 'Flight', 4, 2200.00),
(5, '2026-12-19', 'Hotel', 5, 8000.00),
(6, '2026-12-19', 'Tour', 6, 3500.00),
(7, '2026-12-19', 'Flight', 7, 4000.00),
(8, '2026-12-19', 'Hotel', 8, 5500.00),
(9, '2026-12-19', 'Tour', 9, 1800.00),
(10, '2026-12-19', 'Flight', 10, 3000.00);

SELECT * FROM Booking;
INSERT INTO Payment (BookingID, AmountPaid, PaymentDate, Method) VALUES
(1, 5500.00, '2026-12-19', 'UPI'),
(2, 5600.00, '2026-12-19', 'Credit Card'),
(3, 3000.00, '2026-12-19', 'Debit Card'),
(4, 2200.00, '2026-12-19', 'UPI'),
(5, 8000.00, '2026-12-19', 'Net Banking'),
(6, 3500.00, '2026-12-19', 'UPI'),
(7, 4000.00, '2026-12-19', 'Credit Card'),
(8, 5500.00, '2026-12-19', 'Debit Card'),
(9, 1800.00, '2026-12-19', 'UPI'),
(10, 3000.00, '2026-12-19', 'Net Banking');

SELECT * FROM Payment;

SELECT 'Customer' AS TableName, COUNT(*) AS TotalRecords FROM Customer
UNION ALL
SELECT 'Flight', COUNT(*) FROM Flight
UNION ALL
SELECT 'Hotel', COUNT(*) FROM Hotel
UNION ALL
SELECT 'Tour', COUNT(*) FROM Tour
UNION ALL
SELECT 'Booking', COUNT(*) FROM Booking
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment;

INSERT INTO Booking (CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 190
)
SELECT
    MOD(n - 1, 10) + 1,
    '2026-12-19',
    CASE MOD(n - 1, 3)
        WHEN 0 THEN 'Flight'
        WHEN 1 THEN 'Hotel'
        ELSE 'Tour'
    END,
    MOD(n - 1, 10) + 1,
    1000 + (n * 10)
FROM numbers;

SELECT COUNT(*) AS TotalBookings FROM Booking;

SELECT 'Customer' AS TableName, COUNT(*) AS TotalRecords FROM Customer
UNION ALL
SELECT 'Flight', COUNT(*) FROM Flight
UNION ALL
SELECT 'Hotel', COUNT(*) FROM Hotel
UNION ALL
SELECT 'Tour', COUNT(*) FROM Tour
UNION ALL
SELECT 'Booking', COUNT(*) FROM Booking
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment;

INSERT INTO Customer (FirstName, LastName, Email, PassportNumber)
VALUES ('Test', 'User', 'testuser@gmail.com', 'TEST001');

INSERT INTO Customer (FirstName, LastName, Email, PassportNumber)
VALUES ('Another', 'User', 'arun@gmail.com', 'TEST002');

INSERT INTO Flight (FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price)
VALUES ('TEST901', 'Chennai', 'Delhi', '2027-02-01 10:00:00', 10, 3000.00);

INSERT INTO Flight (FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price)
VALUES ('TEST902', 'Chennai', 'Mumbai', '2027-02-02 10:00:00', -5, 3000.00);

INSERT INTO Hotel (HotelName, City, RoomsAvailable, PricePerNight)
VALUES ('Test Hotel', 'Chennai', 5, 2000.00);

INSERT INTO Hotel (HotelName, City, RoomsAvailable, PricePerNight)
VALUES ('Invalid Hotel', 'Chennai', -2, 2000.00);

INSERT INTO Tour (TourName, City, SlotsAvailable, Price)
VALUES ('Test Tour', 'Ooty', 5, 1500.00);

INSERT INTO Tour (TourName, City, SlotsAvailable, Price)
VALUES ('Invalid Tour', 'Ooty', -2, 1500.00);

INSERT INTO Booking (CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES (1, '2026-12-19', 'Flight', 1, 2500.00);

SELECT BookingID, CustomerID, Status
FROM Booking
ORDER BY BookingID DESC
LIMIT 1;

INSERT INTO Booking (CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES (1, '2026-12-19', 'Flight', 1, 2600.00);
INSERT INTO Booking (CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES (9999, '2026-12-19', 'Flight', 1, 2700.00);

INSERT INTO Payment (BookingID, AmountPaid, PaymentDate, Method)
VALUES (1, 1000.00, '2026-12-19', 'UPI');

INSERT INTO Payment (BookingID, AmountPaid, PaymentDate, Method)
VALUES (9999, 1000.00, '2026-12-19', 'UPI');

USE TravelMateDB;

DELETE FROM Payment
WHERE BookingID = 1
AND AmountPaid = 1000.00
AND PaymentDate = '2026-12-19'
AND Method = 'UPI';

DELETE FROM Booking
WHERE CustomerID = 1
AND BookingDate = '2026-12-19'
AND TotalAmount IN (2500.00, 2600.00);

DELETE FROM Flight WHERE FlightNumber = 'TEST901';
DELETE FROM Hotel WHERE HotelName = 'Test Hotel';
DELETE FROM Tour WHERE TourName = 'Test Tour';
DELETE FROM Customer WHERE Email = 'testuser@gmail.com';


USE TravelMateDB;

SELECT 'Customer' AS TableName, COUNT(*) AS TotalRecords FROM Customer
UNION ALL
SELECT 'Flight', COUNT(*) FROM Flight
UNION ALL
SELECT 'Hotel', COUNT(*) FROM Hotel
UNION ALL
SELECT 'Tour', COUNT(*) FROM Tour
UNION ALL
SELECT 'Booking', COUNT(*) FROM Booking
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment;
