-- Aviation Operational Intelligence
-- Day 9: Reusable Analytical Views
-- Dataset: 2015 US Flight Delays and Cancellations

USE aviation_intelligence;


-- 1. Airline KPI summary

CREATE OR REPLACE VIEW vw_airline_kpis AS
SELECT
    a.airline_code,
    a.airline_name,
    COUNT(f.flight_id) AS total_flights,
    SUM(f.cancelled) AS cancelled_flights,
    SUM(f.diverted) AS diverted_flights,

    SUM(CASE
        WHEN f.cancelled = 0
            AND f.diverted = 0
            AND f.arrival_delay < 15
        THEN 1 ELSE 0
    END) AS on_time_flights,

    ROUND(AVG(f.departure_delay), 2)
        AS avg_departure_delay,

    ROUND(AVG(f.arrival_delay), 2)
        AS avg_arrival_delay,

    ROUND(
        SUM(f.cancelled) * 100.0 /
        NULLIF(COUNT(f.flight_id), 0), 2
    ) AS cancellation_pct,

    ROUND(
        SUM(CASE
            WHEN f.cancelled = 0
                AND f.diverted = 0
                AND f.arrival_delay < 15
            THEN 1 ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(f.flight_id), 0), 2
    ) AS reliability_score

FROM flights AS f
INNER JOIN airlines AS a
    ON f.airline_code = a.airline_code

GROUP BY a.airline_code, a.airline_name;


-- 2. Monthly KPI summary

CREATE OR REPLACE VIEW vw_monthly_kpis AS
SELECT
    flight_month,
    COUNT(flight_id) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    SUM(diverted) AS diverted_flights,

    SUM(CASE
        WHEN cancelled = 0
            AND diverted = 0
            AND arrival_delay < 15
        THEN 1 ELSE 0
    END) AS on_time_flights,

    ROUND(AVG(departure_delay), 2)
        AS avg_departure_delay,

    ROUND(AVG(arrival_delay), 2)
        AS avg_arrival_delay,

    ROUND(
        SUM(cancelled) * 100.0 /
        NULLIF(COUNT(flight_id), 0), 2
    ) AS cancellation_pct,

    ROUND(
        SUM(CASE
            WHEN cancelled = 0
                AND diverted = 0
                AND arrival_delay < 15
            THEN 1 ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(flight_id), 0), 2
    ) AS reliability_score

FROM flights
GROUP BY flight_month;


-- 3. Route performance
-- October excluded due to unmatched identifiers.

CREATE OR REPLACE VIEW vw_route_performance AS

WITH route_summary AS (
    SELECT
        origin_airport,
        destination_airport,
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,
        SUM(diverted) AS diverted_flights,
        AVG(arrival_delay) AS avg_arrival_delay
    FROM flights
    WHERE flight_month <> 10
    GROUP BY origin_airport, destination_airport
)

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

FROM route_summary AS r

INNER JOIN airports AS o
    ON r.origin_airport = o.airport_code

INNER JOIN airports AS d
    ON r.destination_airport = d.airport_code;


-- 4. Airport departure performance
-- October excluded due to unmatched identifiers.

CREATE OR REPLACE VIEW vw_airport_performance AS

WITH airport_summary AS (
    SELECT
        origin_airport,
        COUNT(flight_id) AS total_flights,
        COUNT(departure_delay) AS recorded_departures,
        SUM(cancelled) AS cancelled_flights,
        AVG(departure_delay) AS avg_departure_delay,
        AVG(taxi_out) AS avg_taxi_out
    FROM flights
    WHERE flight_month <> 10
    GROUP BY origin_airport
)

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

FROM airport_summary AS s
INNER JOIN airports AS a
    ON s.origin_airport = a.airport_code;


-- 5. Validate analytical views

SELECT *
FROM vw_airline_kpis
ORDER BY reliability_score DESC;

SELECT *
FROM vw_monthly_kpis
ORDER BY flight_month;

SELECT *
FROM vw_route_performance
WHERE total_flights >= 1000
ORDER BY cancellation_pct DESC
LIMIT 10;

SELECT *
FROM vw_airport_performance
WHERE recorded_departures >= 10000
ORDER BY avg_departure_delay DESC
LIMIT 10;