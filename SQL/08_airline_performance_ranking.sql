-- Aviation Operational Intelligence
-- Day 6: Airline Performance Ranking

USE aviation_intelligence;


-- 1. Annual airline on-time performance ranking

WITH airline_summary AS (
    SELECT
        airline_code,
        COUNT(flight_id) AS eligible_flights,
        AVG(arrival_delay < 15) * 100 AS on_time_pct,
        AVG(arrival_delay) AS avg_arrival_delay
    FROM flights
    WHERE cancelled = 0
        AND diverted = 0
        AND arrival_delay IS NOT NULL
    GROUP BY airline_code
)
SELECT
    a.airline_name,
    s.eligible_flights,
    ROUND(s.on_time_pct, 2) AS on_time_pct,
    ROUND(s.avg_arrival_delay, 2) AS avg_arrival_delay,
    DENSE_RANK() OVER(
        ORDER BY s.on_time_pct DESC
    ) AS performance_rank
FROM airline_summary AS s
INNER JOIN airlines AS a
    ON s.airline_code = a.airline_code
ORDER BY performance_rank;


-- 2. Monthly airline performance consistency

WITH monthly_summary AS (
    SELECT
        flight_month,
        airline_code,
        AVG(arrival_delay < 15) * 100 AS on_time_pct
    FROM flights
    WHERE cancelled = 0
        AND diverted = 0
        AND arrival_delay IS NOT NULL
    GROUP BY flight_month, airline_code
),
monthly_rankings AS (
    SELECT
        flight_month,
        airline_code,
        DENSE_RANK() OVER(
            PARTITION BY flight_month
            ORDER BY on_time_pct DESC
        ) AS monthly_rank
    FROM monthly_summary
)
SELECT
    a.airline_name,
    COUNT(r.flight_month) AS months_observed,
    SUM(
        CASE WHEN r.monthly_rank <= 3 THEN 1
             ELSE 0
        END
    ) AS top_three_months,
    ROUND(AVG(r.monthly_rank), 2) AS avg_monthly_rank
FROM monthly_rankings AS r
INNER JOIN airlines AS a
    ON r.airline_code = a.airline_code
GROUP BY a.airline_code, a.airline_name
ORDER BY top_three_months DESC, avg_monthly_rank;