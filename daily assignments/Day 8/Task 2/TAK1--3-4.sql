
IF DB_ID('AirlineBookingDay8_Set2_J8') IS NULL
    CREATE DATABASE AirlineBookingDay8_Set2_J8;
GO

USE AirlineBookingDay8_Set2_J8;
GO

-- DROP PROCEDURE
IF OBJECT_ID('book_airline_seat', 'P') IS NOT NULL
    DROP PROCEDURE book_airline_seat;
GO

-- DROP TABLES
IF OBJECT_ID('bookings', 'U') IS NOT NULL
    DROP TABLE bookings;

IF OBJECT_ID('flight_seats', 'U') IS NOT NULL
    DROP TABLE flight_seats;

IF OBJECT_ID('passengers', 'U') IS NOT NULL
    DROP TABLE passengers;
GO

-- TABLE CREATION
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100) NOT NULL
);

CREATE TABLE flight_seats (
    flight_id INT NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    seat_status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE',
    PRIMARY KEY (flight_id, seat_no)
);

CREATE TABLE bookings (
    booking_id INT IDENTITY(1,1) PRIMARY KEY,
    flight_id INT NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    passenger_id INT NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    booking_time DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT fk_airline_passenger
        FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    CONSTRAINT fk_airline_seat
        FOREIGN KEY (flight_id, seat_no)
        REFERENCES flight_seats(flight_id, seat_no),
    CONSTRAINT uq_flight_seat UNIQUE (flight_id, seat_no)
);
GO

-- INSERT PASSENGERS
INSERT INTO passengers VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Charan'),
(4, 'Divya'),
(5, 'Esha'),
(6, 'Farhan');

-- INSERT FLIGHT SEATS
INSERT INTO flight_seats VALUES
(101, '1A', 'AVAILABLE'),
(101, '1B', 'AVAILABLE'),
(101, '1C', 'BOOKED'),
(101, '1D', 'BOOKED'),
(101, '1E', 'BOOKED'),
(101, '1F', 'AVAILABLE');

-- INSERT EXISTING BOOKINGS
INSERT INTO bookings
(flight_id, seat_no, passenger_id, fare, booking_time)
VALUES
(101, '1C', 2, 500.00, '2026-12-01 09:00:00'),
(101, '1D', 3, 500.00, '2026-12-01 09:15:00'),
(101, '1E', 4, 400.00, '2026-12-01 09:30:00');
GO

-- STORED PROCEDURE
CREATE PROCEDURE book_airline_seat
    @p_flight_id INT,
    @p_seat_no VARCHAR(10),
    @p_passenger_id INT,
    @p_fare DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @v_status VARCHAR(20);
    DECLARE @v_passenger INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @v_status = seat_status
        FROM flight_seats WITH (UPDLOCK, HOLDLOCK)
        WHERE flight_id = @p_flight_id
          AND seat_no = @p_seat_no;

        IF @v_status IS NULL OR @v_status <> 'AVAILABLE'
        BEGIN
            THROW 50001, 'Seat is not available', 1;
        END;

        SELECT @v_passenger = COUNT(*)
        FROM passengers
        WHERE passenger_id = @p_passenger_id;

        IF @v_passenger = 0
        BEGIN
            THROW 50002, 'Passenger does not exist', 1;
        END;

        INSERT INTO bookings
        (flight_id, seat_no, passenger_id, fare)
        VALUES
        (@p_flight_id, @p_seat_no, @p_passenger_id, @p_fare);

        UPDATE flight_seats
        SET seat_status = 'BOOKED'
        WHERE flight_id = @p_flight_id
          AND seat_no = @p_seat_no;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO

-- CALL STORED PROCEDURE
EXEC book_airline_seat 101, '1A', 1, 700.00;
GO

-- DISPLAY FLIGHT SEATS
SELECT *
FROM flight_seats
WHERE flight_id = 101
ORDER BY seat_no;

-- DISPLAY BOOKINGS
SELECT *
FROM bookings
ORDER BY booking_id;

-- PASSENGER BOOKING DETAILS
SELECT
    p.passenger_name,
    b.flight_id,
    b.seat_no,
    b.fare
FROM bookings b
JOIN passengers p
    ON b.passenger_id = p.passenger_id
ORDER BY b.flight_id, b.fare DESC;

-- RANK AND DENSE_RANK
SELECT
    p.passenger_name,
    b.flight_id,
    b.fare,
    RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,
    DENSE_RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank
FROM bookings b
JOIN passengers p
    ON b.passenger_id = p.passenger_id
ORDER BY b.flight_id, b.fare DESC;

-- RUNNING REVENUE USING CTE AND WINDOW FUNCTION
WITH FlightRevenue AS (
    SELECT
        b.booking_id,
        b.flight_id,
        b.seat_no,
        p.passenger_name,
        b.fare,
        b.booking_time
    FROM bookings b
    JOIN passengers p
        ON b.passenger_id = p.passenger_id
)
SELECT
    booking_id,
    flight_id,
    seat_no,
    passenger_name,
    fare,
    booking_time,
    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY booking_time, booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_revenue
FROM FlightRevenue
ORDER BY flight_id, booking_time, booking_id;
