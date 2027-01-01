-- Aviation Operational Intelligence
-- Day 10: Final Project Validation
-- Dataset: 2015 US Flight Delays and Cancellations

USE aviation_intelligence;


-- 1. Validate database record counts

SELECT
    'Flights' AS table_name,
    COUNT(flight_id) AS total_records
FROM flights

UNION ALL

SELECT
    'Airlines',
    COUNT(airline_code)
FROM airlines

UNION ALL

SELECT
    'Airports',
    COUNT(airport_code)
FROM airports;


-- 2. Validate final project KPIs

WITH final_summary AS (
    SELECT
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,
        SUM(diverted) AS diverted_flights,

        SUM(CASE
            WHEN cancelled = 0
                AND diverted = 0
                AND arrival_delay IS NOT NULL
            THEN 1 ELSE 0
        END) AS eligible_flights,

        SUM(CASE
            WHEN cancelled = 0
                AND diverted = 0
                AND arrival_delay < 15
            THEN 1 ELSE 0
        END) AS on_time_flights,

        AVG(arrival_delay) AS avg_arrival_delay

    FROM flights
)

SELECT
    total_flights,
    cancelled_flights,
    diverted_flights,
    eligible_flights,
    on_time_flights,

    ROUND(cancelled_flights * 100.0 /
        NULLIF(total_flights, 0), 2)
        AS cancellation_pct,

    ROUND(diverted_flights * 100.0 /
        NULLIF(total_flights, 0), 2)
        AS diversion_pct,

    ROUND(on_time_flights * 100.0 /
        NULLIF(eligible_flights, 0), 2)
        AS on_time_pct,

    ROUND(on_time_flights * 100.0 /
        NULLIF(total_flights, 0), 2)
        AS reliability_score,

    ROUND(avg_arrival_delay, 2)
        AS avg_arrival_delay

FROM final_summary;


-- 3. Airport identifier consistency validation

SELECT
    f.flight_month,
    COUNT(f.flight_id) AS total_flights,

    COUNT(o.airport_code) AS matched_origins,
    COUNT(d.airport_code) AS matched_destinations,

    SUM(CASE
        WHEN o.airport_code IS NULL
            OR d.airport_code IS NULL
        THEN 1 ELSE 0
    END) AS unmatched_flights

FROM flights AS f

LEFT JOIN airports AS o
    ON f.origin_airport = o.airport_code

LEFT JOIN airports AS d
    ON f.destination_airport = d.airport_code

GROUP BY f.flight_month
ORDER BY f.flight_month;


-- 4. Validate airport and route analysis coverage

SELECT
    COUNT(flight_id) AS total_flights,

    SUM(CASE
        WHEN flight_month <> 10 THEN 1
        ELSE 0
    END) AS included_flights,

    SUM(CASE
        WHEN flight_month = 10 THEN 1
        ELSE 0
    END) AS excluded_flights

FROM flights;