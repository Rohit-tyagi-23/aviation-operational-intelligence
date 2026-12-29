-- Aviation Operational Intelligence
-- Day 4: Disruption and Benchmark Analysis

USE aviation_intelligence;


-- 1. Flight operational status classification

SELECT
    CASE
        WHEN cancelled = 1 THEN 'Cancelled'
        WHEN diverted = 1 THEN 'Diverted'
        WHEN arrival_delay IS NULL THEN 'Unknown'
        WHEN arrival_delay >= 15 THEN 'Delayed'
        ELSE 'On Time'
    END AS flight_status,
    COUNT(flight_id) AS total_flights
FROM flights
GROUP BY flight_status
ORDER BY total_flights DESC;


-- 2. Airlines exceeding the overall
-- average departure delay

SELECT
    airline_code,
    COUNT(flight_id) AS flights_with_recorded_delay,
    ROUND(AVG(departure_delay), 2) AS avg_departure_delay
FROM flights
WHERE departure_delay IS NOT NULL
GROUP BY airline_code
HAVING AVG(departure_delay) > (
    SELECT AVG(departure_delay)
    FROM flights
)
ORDER BY avg_departure_delay DESC;


-- 3. Consolidated list of raw airport identifiers
-- Includes both alphabetic and numeric identifiers

SELECT origin_airport AS airport_identifier
FROM flights

UNION

SELECT destination_airport
FROM flights;


-- 4. Airlines with more than 100,000 flight records

SELECT airline_name, airline_code
FROM airlines
WHERE airline_code IN (
    SELECT airline_code
    FROM flights
    GROUP BY airline_code
    HAVING COUNT(flight_id) > 100000
);


-- 5. Airport reference inventory by state
-- Using a correlated subquery

SELECT
    a.airport_name,
    a.state,
    (
        SELECT COUNT(b.airport_code)
        FROM airports AS b
        WHERE b.state = a.state
    ) AS total_airports_in_state
FROM airports AS a;