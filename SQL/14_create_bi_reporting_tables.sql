-- Aviation Operational Intelligence
-- Power BI Reporting Layer
-- Precomputed reporting tables for optimized imports
-- Dataset: 2015 US Flight Delays and Cancellations

USE aviation_intelligence;


-- ==================================================
-- 1. Route Performance Reporting Table
-- October excluded due to unmatched airport identifiers
-- ==================================================

CREATE TABLE bi_route_performance AS
SELECT
    r.origin_airport,
    r.destination_airport,

    CONCAT(
        r.origin_airport, ' - ', r.destination_airport
    ) AS flight_route,

    o.airport_name AS origin_name,
    d.airport_name AS destination_name,

    r.total_flights,
    r.cancelled_flights,
    r.diverted_flights,

    ROUND(r.avg_arrival_delay, 2)
        AS avg_arrival_delay,

    ROUND(
        r.cancelled_flights * 100.0 /
        NULLIF(r.total_flights, 0), 2
    ) AS cancellation_pct

FROM (
    SELECT
        origin_airport,
        destination_airport,
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,
        SUM(diverted) AS diverted_flights,
        AVG(arrival_delay) AS avg_arrival_delay

    FROM flights FORCE INDEX (PRIMARY)

    WHERE flight_month <> 10
    GROUP BY origin_airport, destination_airport
) AS r

INNER JOIN airports AS o
    ON r.origin_airport = o.airport_code

INNER JOIN airports AS d
    ON r.destination_airport = d.airport_code;


-- ==================================================
-- 2. Airport Performance Reporting Table
-- October excluded due to unmatched airport identifiers
-- ==================================================

CREATE TABLE bi_airport_performance AS
SELECT
    a.airport_code,
    a.airport_name,
    a.city,
    a.state,
    s.total_flights,
    s.recorded_departures,
    s.cancelled_flights,

    ROUND(s.avg_departure_delay, 2)
        AS avg_departure_delay,

    ROUND(s.avg_taxi_out, 2)
        AS avg_taxi_out,

    ROUND(
        s.cancelled_flights * 100.0 /
        NULLIF(s.total_flights, 0), 2
    ) AS cancellation_pct

FROM (
    SELECT
        origin_airport,
        COUNT(flight_id) AS total_flights,
        COUNT(departure_delay) AS recorded_departures,
        SUM(cancelled) AS cancelled_flights,
        AVG(departure_delay) AS avg_departure_delay,
        AVG(taxi_out) AS avg_taxi_out

    FROM flights FORCE INDEX (PRIMARY)

    WHERE flight_month <> 10
    GROUP BY origin_airport
) AS s

INNER JOIN airports AS a
    ON s.origin_airport = a.airport_code;


-- ==================================================
-- 3. Delay Cause Reporting Table
-- All 12 months included
-- ==================================================

CREATE TABLE bi_delay_causes AS

WITH delay_totals AS (
    SELECT
        SUM(late_aircraft_delay) AS late_aircraft_minutes,
        SUM(airline_delay) AS airline_minutes,
        SUM(air_system_delay) AS air_system_minutes,
        SUM(weather_delay) AS weather_minutes,
        SUM(security_delay) AS security_minutes

    FROM flights FORCE INDEX (PRIMARY)
)

SELECT
    'Late Aircraft' AS delay_cause,
    late_aircraft_minutes AS delay_minutes
FROM delay_totals

UNION ALL

SELECT 'Airline', airline_minutes
FROM delay_totals

UNION ALL

SELECT 'Air System', air_system_minutes
FROM delay_totals

UNION ALL

SELECT 'Weather', weather_minutes
FROM delay_totals

UNION ALL

SELECT 'Security', security_minutes
FROM delay_totals;


-- ==================================================
-- 4. Route Reporting Table Validation
-- Expected: 4,693 routes and 5,332,914 flights
-- ==================================================

SELECT
    COUNT(*) AS total_routes,
    SUM(total_flights) AS covered_flights
FROM bi_route_performance;


-- Top 10 routes by cancellation rate
-- Minimum 1,000 scheduled flights

SELECT *
FROM bi_route_performance
WHERE total_flights >= 1000
ORDER BY cancellation_pct DESC
LIMIT 10;


-- ==================================================
-- 5. Airport Reporting Table Validation
-- Expected: 322 airports and 5,332,914 flights
-- ==================================================

SELECT
    COUNT(*) AS total_airports,
    SUM(total_flights) AS covered_flights
FROM bi_airport_performance;


-- Top 10 airports by average departure delay
-- Minimum 10,000 recorded departures

SELECT *
FROM bi_airport_performance
WHERE recorded_departures >= 10000
ORDER BY avg_departure_delay DESC
LIMIT 10;


-- ==================================================
-- 6. Delay Cause Reporting Table Validation
-- Expected: 5 categories and 62,651,867 delay minutes
-- ==================================================

SELECT *
FROM bi_delay_causes
ORDER BY delay_minutes DESC;


SELECT
    COUNT(*) AS total_delay_categories,
    SUM(delay_minutes) AS total_assigned_delay_minutes
FROM bi_delay_causes;


-- ==================================================
-- 7. Observed Performance Results
-- ==================================================

-- Route reporting table:
-- Records: 4,693
-- Creation time: 126.953 seconds

-- Airport reporting table:
-- Records: 322
-- Creation time: 98.562 seconds

-- Delay cause reporting table:
-- Records: 5
-- Creation time: 15.515 seconds

-- Subsequent ranking queries displayed 0.000 seconds
-- in MySQL Workbench during testing.

-- Reporting tables store precomputed results.
-- They must be rebuilt if the underlying dataset changes.
-- Creation statements are intended for initial setup.