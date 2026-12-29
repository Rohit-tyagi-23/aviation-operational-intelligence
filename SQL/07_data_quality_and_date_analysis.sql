-- Aviation Operational Intelligence
-- Day 5: Data Quality and Date Analysis

USE aviation_intelligence;


-- 1. Missing data assessment by flight status

SELECT
    CASE
        WHEN cancelled = 1 THEN 'Cancelled'
        WHEN diverted = 1 THEN 'Diverted'
        ELSE 'Not Cancelled or Diverted'
    END AS flight_status,

    COUNT(flight_id) AS total_flights,

    COUNT(flight_id) - COUNT(departure_delay)
        AS missing_departure_delays,

    COUNT(flight_id) - COUNT(arrival_delay)
        AS missing_arrival_delays,

    COUNT(flight_id) - COUNT(NULLIF(TRIM(tail_number), ''))
        AS missing_tail_numbers

FROM flights
GROUP BY flight_status
ORDER BY total_flights DESC;


-- 2. Weekday operational performance
-- Construct flight dates using a CTE

WITH prepared_flights AS (
    SELECT
        flight_id,
        STR_TO_DATE(
            CONCAT(flight_year, '-', flight_month, '-', flight_day),
            '%Y-%c-%e'
        ) AS flight_date,
        cancelled
    FROM flights
)
SELECT
    WEEKDAY(flight_date) + 1 AS weekday_number,
    DAYNAME(flight_date) AS weekday_name,
    COUNT(flight_id) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    ROUND(
        SUM(cancelled) * 100.0 /
        NULLIF(COUNT(flight_id), 0), 2
    ) AS cancellation_pct
FROM prepared_flights
GROUP BY weekday_number, weekday_name
ORDER BY weekday_number;