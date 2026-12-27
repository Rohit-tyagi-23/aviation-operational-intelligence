-- Project: Aviation Operational Intelligence
-- Purpose: Exploratory data analysis

USE aviation_intelligence;

-- 1. Overall flight statistics
SELECT
    COUNT(*) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    SUM(diverted) AS diverted_flights,
    AVG(arrival_delay) AS avg_arrival_delay
FROM flights;

-- 2. Monthly flight volume and cancellation rate
SELECT
    flight_month,
    COUNT(*) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    ROUND(AVG(cancelled) * 100, 2) AS cancellation_pct
FROM flights
GROUP BY flight_month
ORDER BY flight_month;

-- 3. Airline reliability
SELECT
    airline_code,
    COUNT(*) AS eligible_flights,
    ROUND(AVG(arrival_delay), 2) AS avg_arrival_delay,
    ROUND(AVG(arrival_delay < 15) * 100, 2) AS on_time_pct
FROM flights
WHERE cancelled = 0
    AND diverted = 0
    AND arrival_delay IS NOT NULL
GROUP BY airline_code
ORDER BY on_time_pct DESC;

-- 4. Airport identifier coverage
SELECT
    COUNT(DISTINCT origin_airport) AS unique_origins,
    COUNT(DISTINCT destination_airport) AS unique_destinations
FROM flights;