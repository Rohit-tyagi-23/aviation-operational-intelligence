-- Project: Aviation Operational Intelligence
-- Purpose: Create database and table structures

CREATE DATABASE IF NOT EXISTS aviation_intelligence;

USE aviation_intelligence;

-- Airlines table
CREATE TABLE IF NOT EXISTS airlines (
    airline_code CHAR(2) PRIMARY KEY,
    airline_name VARCHAR(100) NOT NULL
);

-- Airports table
CREATE TABLE IF NOT EXISTS airports (
    airport_code CHAR(3) PRIMARY KEY,
    airport_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    state CHAR(2),
    country VARCHAR(50),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

-- Flights table
CREATE TABLE IF NOT EXISTS flights (
    flight_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    -- Flight identification
    flight_year SMALLINT,
    flight_month TINYINT,
    flight_day TINYINT,
    day_of_week TINYINT,
    airline_code CHAR(2),
    flight_number INT,
    tail_number VARCHAR(10),

    -- Route information
    origin_airport VARCHAR(10),
    destination_airport VARCHAR(10),

    -- Departure information
    scheduled_departure CHAR(4),
    departure_time CHAR(4),
    departure_delay INT,
    taxi_out INT,
    wheels_off CHAR(4),

    -- Flight duration and distance
    scheduled_time INT,
    elapsed_time INT,
    air_time INT,
    distance INT,

    -- Arrival information
    wheels_on CHAR(4),
    taxi_in INT,
    scheduled_arrival CHAR(4),
    arrival_time CHAR(4),
    arrival_delay INT,

    -- Flight disruptions
    diverted BOOLEAN,
    cancelled BOOLEAN,
    cancellation_reason CHAR(1),

    -- Delay causes
    air_system_delay INT,
    security_delay INT,
    airline_delay INT,
    late_aircraft_delay INT,
    weather_delay INT
);