
USE TravelMateDB;
GO

-- 1. UNIQUE CONSTRAINT TEST

-- Valid insert
INSERT INTO Customer
(FirstName, LastName, Email, PassportNumber)
VALUES
('Test', 'User', 'testuser@gmail.com', 'TEST001');
GO

-- Invalid insert: duplicate Email
INSERT INTO Customer
(FirstName, LastName, Email, PassportNumber)
VALUES
('Another', 'User', 'arun@gmail.com', 'TEST002');
GO

-- 2. CHECK CONSTRAINT TEST: FLIGHT

-- Valid insert
INSERT INTO Flight
(FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price)
VALUES
('TEST901', 'Chennai', 'Delhi', '2027-02-01 10:00:00', 10, 3000.00);
GO

-- Invalid insert: negative seats
INSERT INTO Flight
(FlightNumber, Origin, Destination, DepartureTime, SeatsAvailable, Price)
VALUES
('TEST902', 'Chennai', 'Mumbai', '2027-02-02 10:00:00', -5, 3000.00);
GO

-- 3. CHECK CONSTRAINT TEST: HOTEL

-- Valid insert
INSERT INTO Hotel
(HotelName, City, RoomsAvailable, PricePerNight)
VALUES
('Test Hotel', 'Chennai', 5, 2000.00);
GO

-- Invalid insert
INSERT INTO Hotel
(HotelName, City, RoomsAvailable, PricePerNight)
VALUES
('Invalid Hotel', 'Chennai', -2, 2000.00);
GO

-- 4. CHECK CONSTRAINT TEST: TOUR

-- Valid insert
INSERT INTO Tour
(TourName, City, SlotsAvailable, Price)
VALUES
('Test Tour', 'Ooty', 5, 1500.00);
GO

-- Invalid insert
INSERT INTO Tour
(TourName, City, SlotsAvailable, Price)
VALUES
('Invalid Tour', 'Ooty', -2, 1500.00);
GO

-- 5. DEFAULT CONSTRAINT TEST

INSERT INTO Booking
(CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES
(1, '2026-12-19', 'Flight', 1, 2500.00);
GO

SELECT TOP 1 BookingID, Status
FROM Booking
ORDER BY BookingID DESC;
GO

-- 6. FOREIGN KEY TEST: BOOKING -> CUSTOMER

-- Valid CustomerID
INSERT INTO Booking
(CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES
(1, '2026-12-19', 'Flight', 1, 2600.00);
GO

-- Invalid CustomerID
INSERT INTO Booking
(CustomerID, BookingDate, BookingType, ReferenceID, TotalAmount)
VALUES
(9999, '2026-12-19', 'Flight', 1, 2700.00);
GO

-- 7. FOREIGN KEY TEST: PAYMENT -> BOOKING

-- Valid BookingID
INSERT INTO Payment
(BookingID, AmountPaid, PaymentDate, Method)
VALUES
(1, 1000.00, '2026-12-19', 'UPI');
GO

-- Invalid BookingID
INSERT INTO Payment
(BookingID, AmountPaid, PaymentDate, Method)
VALUES
(9999, 1000.00, '2026-12-19', 'UPI');
GO
