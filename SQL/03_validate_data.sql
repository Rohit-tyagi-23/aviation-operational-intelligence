-- Project: Aviation Operational Intelligence
-- Purpose: Initial data validation after import

USE aviation_intelligence;

-- Verify all three tables exist
SHOW TABLES;

-- Validate airline records (Expected: 14)
SELECT COUNT(*) AS total_airlines
FROM airlines;

-- Validate airport records (Expected: 322)
SELECT COUNT(*) AS total_airports
FROM airports;

-- Validate flight records (Expected: 5819079)
SELECT COUNT(*) AS total_flights
FROM flights;

-- Verify table structures
DESCRIBE airlines;
DESCRIBE airports;
DESCRIBE flights;

-- Preview airline and airport data
SELECT * FROM airlines LIMIT 10;

SELECT * FROM airports LIMIT 10;

-- Preview flight records
SELECT
    flight_id,
    airline_code,
    origin_airport,
    destination_airport,
    departure_delay,
    arrival_delay
FROM flights
ORDER BY flight_id
LIMIT 10;