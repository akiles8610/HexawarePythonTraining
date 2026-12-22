
USE TravelMateDB;
GO

-- 1. CUSTOMER DATA

INSERT INTO Customer (FirstName, LastName, Email, PassportNumber)
VALUES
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
GO

-- 2. FLIGHT DATA

INSERT INTO Flight
(FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price)
VALUES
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
GO

-- 3. HOTEL DATA

INSERT INTO Hotel (HotelName, City, RoomsAvailable, PricePerNight)
VALUES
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
GO

-- 4. TOUR DATA

INSERT INTO Tour (TourName, City, SlotsAvailable, Price)
VALUES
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
GO

-- 5. BOOKING DATA (FIRST 10 RECORDS)

INSERT INTO Booking
(CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES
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
GO

-- 6. PAYMENT DATA

INSERT INTO Payment (BookingID, AmountPaid, PaymentDate, Method)
VALUES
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
GO

-- 7. ADDITIONAL 190 BOOKING RECORDS

;WITH Numbers AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM Numbers
    WHERE n < 190
)
INSERT INTO Booking
(CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
SELECT
    ((n - 1) % 10) + 1,
    '2026-12-19',
    CASE (n - 1) % 3
        WHEN 0 THEN 'Flight'
        WHEN 1 THEN 'Hotel'
        ELSE 'Tour'
    END,
    ((n - 1) % 10) + 1,
    1000 + (n * 10)
FROM Numbers
OPTION (MAXRECURSION 200);
GO
