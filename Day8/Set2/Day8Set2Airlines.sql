
CREATE DATABASE AirlineDB;

USE AirlineDB;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_name VARCHAR(50),
    source VARCHAR(50),
    destination VARCHAR(50)
);

INSERT INTO flights VALUES
(101, 'Indigo', 'Chennai', 'Delhi'),
(102, 'Air India', 'Mumbai', 'Bangalore');

CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(50),
    age INT
) ;

INSERT INTO passengers VALUES
(1, 'Sreeja', 21),
(2, 'Mary', 22),
(3, 'John', 25),
(4, 'David', 24),
(5, 'Peter', 23),
(6, 'Anu', 22);

CREATE TABLE seats (
    seat_id INT PRIMARY KEY,
    flight_id INT,
    seat_number VARCHAR(10),
    seat_status VARCHAR(20) DEFAULT 'AVAILABLE',
    FOREIGN KEY (flight_id)
    REFERENCES flights(flight_id),
    UNIQUE (flight_id, seat_number)
);

INSERT INTO seats VALUES
(1, 101, 'A1', 'BOOKED'),
(2, 101, 'A2', 'BOOKED'),
(3, 101, 'A3', 'BOOKED'),
(4, 101, 'A4', 'AVAILABLE'),
(5, 101, 'A5', 'AVAILABLE'),
(6, 102, 'B1', 'BOOKED'),
(7, 102, 'B2', 'BOOKED'),
(8, 102, 'B3', 'AVAILABLE'),
(9, 102, 'B4', 'AVAILABLE');

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    seat_id INT UNIQUE,
    fare DECIMAL(10,2),
    booking_date DATE,
    FOREIGN KEY (passenger_id)
    REFERENCES passengers(passenger_id),
    FOREIGN KEY (flight_id)
    REFERENCES flights(flight_id),
    FOREIGN KEY (seat_id)
    REFERENCES seats(seat_id)
);

INSERT INTO bookings VALUES
(1, 1, 101, 1, 5000, '2026-12-01'),
(2, 2, 101, 2, 6000, '2026-12-02'),
(3, 3, 101, 3, 6000, '2026-12-03'),
(4, 4, 102, 6, 4500, '2026-12-04'),
(5, 5, 102, 7, 5500, '2026-12-05'),
(6, 6, 102, 8, 5500, '2026-12-06');

SELECT * FROM flights;

SELECT * FROM passengers;

SELECT * FROM seats;

SELECT * FROM bookings;
