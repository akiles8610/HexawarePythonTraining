
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    PassportNumber VARCHAR(30)
);
GO

CREATE TABLE Flight (
    FlightID INT IDENTITY(1,1) PRIMARY KEY,
    FlightNumber VARCHAR(20),
    Origin VARCHAR(50),
    Destination VARCHAR(50),
    DepartureTime DATETIME2,
    SeatsAvailable INT CHECK (SeatsAvailable >= 0),
    Price DECIMAL(10,2)
);
GO

CREATE TABLE Hotel (
    HotelID INT IDENTITY(1,1) PRIMARY KEY,
    HotelName VARCHAR(100),
    City VARCHAR(50),
    RoomsAvailable INT CHECK (RoomsAvailable >= 0),
    PricePerNight DECIMAL(10,2)
);
GO

CREATE TABLE Tour (
    TourID INT IDENTITY(1,1) PRIMARY KEY,
    TourName VARCHAR(100),
    City VARCHAR(50),
    SlotsAvailable INT CHECK (SlotsAvailable >= 0),
    Price DECIMAL(10,2)
);
GO

CREATE TABLE Booking (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    BookingDate DATE,
    BookingType VARCHAR(20),
    ReferenceID INT,
    Status VARCHAR(20) DEFAULT 'Confirmed',
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
GO

CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    BookingID INT,
    AmountPaid DECIMAL(10,2),
    PaymentDate DATE,
    Method VARCHAR(30),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO
