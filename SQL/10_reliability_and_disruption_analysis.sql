-- Aviation Operational Intelligence
-- Day 8: Reliability and Disruption Analysis
-- Dataset: 2015 US Flight Delays and Cancellations

USE aviation_intelligence;


-- 1. Airline reliability scorecard

WITH airline_summary AS (
    SELECT
        airline_code,
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,
        SUM(diverted) AS diverted_flights,

        SUM(CASE
            WHEN cancelled = 0
                AND diverted = 0
                AND arrival_delay < 15
            THEN 1
            ELSE 0
        END) AS on_time_flights

    FROM flights
    GROUP BY airline_code
),

airline_scores AS (
    SELECT
        *,
        on_time_flights * 100.0 /
        NULLIF(total_flights, 0) AS reliability_score
    FROM airline_summary
)

SELECT
    a.airline_name,
    s.total_flights,
    s.on_time_flights,

    ROUND(s.cancelled_flights * 100.0 /
        NULLIF(s.total_flights, 0), 2) AS cancellation_pct,

    ROUND(s.diverted_flights * 100.0 /
        NULLIF(s.total_flights, 0), 2) AS diversion_pct,

    ROUND(s.reliability_score, 2) AS reliability_score,

    DENSE_RANK() OVER (
        ORDER BY s.reliability_score DESC
    ) AS reliability_rank

FROM airline_scores AS s
INNER JOIN airlines AS a
    ON s.airline_code = a.airline_code

ORDER BY reliability_rank;


-- 2. Delay cause contribution analysis

WITH delay_totals AS (
    SELECT
        SUM(airline_delay) AS airline_minutes,
        SUM(weather_delay) AS weather_minutes,
        SUM(air_system_delay) AS air_system_minutes,
        SUM(security_delay) AS security_minutes,
        SUM(late_aircraft_delay) AS late_aircraft_minutes
    FROM flights
),

delay_breakdown AS (
    SELECT
        'Airline' AS delay_cause,
        airline_minutes AS delay_minutes
    FROM delay_totals

    UNION ALL
    SELECT 'Weather', weather_minutes
    FROM delay_totals

    UNION ALL
    SELECT 'Air System', air_system_minutes
    FROM delay_totals

    UNION ALL
    SELECT 'Security', security_minutes
    FROM delay_totals

    UNION ALL
    SELECT 'Late Aircraft', late_aircraft_minutes
    FROM delay_totals
)

SELECT
    delay_cause,
    delay_minutes,

    ROUND(delay_minutes / 60.0, 2) AS delay_hours,

    ROUND(
        delay_minutes * 100.0 /
        NULLIF(SUM(delay_minutes) OVER (), 0), 2
    ) AS contribution_pct

FROM delay_breakdown
ORDER BY delay_minutes DESC;


-- 3. High-risk flight routes
-- October excluded due to unmatched airport identifiers.
-- Minimum threshold: 1,000 scheduled flights.

WITH route_summary AS (
    SELECT
        origin_airport,
        destination_airport,
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,
        AVG(arrival_delay) AS avg_arrival_delay,

        SUM(CASE
            WHEN cancelled = 0
                AND diverted = 0
                AND arrival_delay < 15
            THEN 1
            ELSE 0
        END) AS on_time_flights

    FROM flights
    WHERE flight_month <> 10

    GROUP BY origin_airport, destination_airport
    HAVING COUNT(flight_id) >= 1000
)

SELECT
    CONCAT(
        r.origin_airport, ' - ', r.destination_airport
    ) AS flight_route,

    o.airport_name AS origin_name,
    d.airport_name AS destination_name,

    r.total_flights,
    r.cancelled_flights,

    ROUND(
        r.cancelled_flights * 100.0 /
        NULLIF(r.total_flights, 0), 2
    ) AS cancellation_pct,

    ROUND(r.avg_arrival_delay, 2) AS avg_arrival_delay,

    ROUND(
        r.on_time_flights * 100.0 /
        NULLIF(r.total_flights, 0), 2
    ) AS reliability_score

FROM route_summary AS r

INNER JOIN airports AS o
    ON r.origin_airport = o.airport_code

INNER JOIN airports AS d
    ON r.destination_airport = d.airport_code

ORDER BY cancellation_pct DESC
LIMIT 10;


-- 4. Airport operational performance
-- October excluded due to unmatched airport identifiers.
-- Minimum threshold: 10,000 recorded departure delays.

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
    HAVING COUNT(departure_delay) >= 10000
)

SELECT
    a.airport_name,
    a.city,
    a.state,

    s.total_flights,
    s.recorded_departures,

    ROUND(s.avg_departure_delay, 2) AS avg_departure_delay,

    ROUND(s.avg_taxi_out, 2) AS avg_taxi_out,

    ROUND(
        s.cancelled_flights * 100.0 /
        NULLIF(s.total_flights, 0), 2
    ) AS cancellation_pct

FROM airport_summary AS s
INNER JOIN airports AS a
    ON s.origin_airport = a.airport_code

ORDER BY avg_departure_delay DESC
LIMIT 10;