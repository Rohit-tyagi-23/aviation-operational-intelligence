-- Aviation Operational Intelligence
-- Day 3: Relational Analysis and Data Quality

USE aviation_intelligence;

-- 1. Flight details with airline and airport names

SELECT
    f.flight_number,
    a.airline_name,
    o.airport_name AS origin_name,
    d.airport_name AS destination_name
FROM flights AS f
LEFT JOIN airlines AS a
    ON f.airline_code = a.airline_code
LEFT JOIN airports AS o
    ON f.origin_airport = o.airport_code
LEFT JOIN airports AS d
    ON f.destination_airport = d.airport_code
LIMIT 10;


-- 2. Validate airline relationships

SELECT
    COUNT(f.flight_id) AS total_flights,
    COUNT(a.airline_code) AS matched_flights,
    COUNT(f.flight_id) - COUNT(a.airline_code)
        AS unmatched_flights
FROM flights AS f
LEFT JOIN airlines AS a
    ON f.airline_code = a.airline_code;


-- 3. Identify unmatched origin airport records

SELECT
    f.flight_number,
    f.origin_airport,
    a.airport_code,
    a.airport_name
FROM flights AS f
LEFT JOIN airports AS a
    ON f.origin_airport = a.airport_code
WHERE a.airport_code IS NULL
LIMIT 10;


-- 4. Monthly airport matching validation

SELECT
    f.flight_month,
    COUNT(f.flight_id) AS total_flights,
    COUNT(o.airport_code) AS matched_origins,
    COUNT(d.airport_code) AS matched_destinations
FROM flights AS f
LEFT JOIN airports AS o
    ON f.origin_airport = o.airport_code
LEFT JOIN airports AS d
    ON f.destination_airport = d.airport_code
GROUP BY f.flight_month
ORDER BY f.flight_month;


-- 5. Top 10 busiest departure airports
-- Limitation: October flights are excluded by
-- INNER JOIN due to unmatched airport identifiers.

SELECT
    a.airport_name,
    a.city,
    COUNT(f.flight_id) AS total_flights,
    ROUND(AVG(f.departure_delay), 2) AS avg_delay
FROM flights AS f
INNER JOIN airports AS a
    ON f.origin_airport = a.airport_code
GROUP BY a.airport_code, a.airport_name, a.city
HAVING COUNT(f.flight_id) >= 10000
ORDER BY total_flights DESC
LIMIT 10;