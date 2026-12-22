erDiagram
    CUSTOMER ||--o{ BOOKING : makes
    BOOKING ||--o{ PAYMENT : has

    CUSTOMER {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        varchar PassportNumber
    }

    FLIGHT {
        int FlightID PK
        varchar FlightNumber
        varchar Origin
        varchar Destination
        datetime DepartureTime
        int SeatsAvailable
        decimal Price
    }

    HOTEL {
        int HotelID PK
        varchar HotelName
        varchar City
        int RoomsAvailable
        decimal PricePerNight
    }

    TOUR {
        int TourID PK
        varchar TourName
        varchar City
        int SlotsAvailable
        decimal Price
    }

    BOOKING {
        int BookingID PK
        int CustomerID FK
        date BookingDate
        varchar BookingType
        int ReferenceID
        varchar Status
        decimal TotalAmount
    }

    PAYMENT {
        int PaymentID PK
        int BookingID FK
        decimal AmountPaid
        date PaymentDate
        varchar Method
    }