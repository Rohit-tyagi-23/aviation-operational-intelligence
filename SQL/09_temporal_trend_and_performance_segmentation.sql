-- Aviation Operational Intelligence
-- Day 7: Temporal Trend and Performance Segmentation
-- Dataset: 2015 US Flight Delays and Cancellations

USE aviation_intelligence;


-- 1. Monthly flight volume and MoM growth analysis

WITH monthly_summary AS (
    SELECT
        flight_month,
        COUNT(flight_id) AS total_flights
    FROM flights
    GROUP BY flight_month
),

monthly_comparison AS (
    SELECT
        flight_month,
        total_flights,

        LAG(total_flights) OVER (
            ORDER BY flight_month
        ) AS previous_month_flights,

        SUM(total_flights) OVER (
            ORDER BY flight_month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_flights

    FROM monthly_summary
)

SELECT
    flight_month,
    total_flights,
    previous_month_flights,
    cumulative_flights,

    ROUND(
        (total_flights - previous_month_flights)
        * 100.0 / NULLIF(previous_month_flights, 0),
        2
    ) AS mom_change_pct

FROM monthly_comparison
ORDER BY flight_month;


-- 2. Monthly cancellation trends and rolling rates

WITH monthly_summary AS (
    SELECT
        flight_month,
        COUNT(flight_id) AS total_flights,
        SUM(cancelled) AS cancelled_flights,

        SUM(cancelled) * 100.0 /
        NULLIF(COUNT(flight_id), 0) AS cancellation_pct

    FROM flights
    GROUP BY flight_month
)

SELECT
    flight_month,
    total_flights,
    cancelled_flights,

    ROUND(cancellation_pct, 2) AS cancellation_pct,

    ROUND(
        cancellation_pct - LAG(cancellation_pct) OVER (
            ORDER BY flight_month
        ), 2
    ) AS mom_change_percentage_points,

    ROUND(
        SUM(cancelled_flights) OVER (
            ORDER BY flight_month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) * 100.0 /
        NULLIF(
            SUM(total_flights) OVER (
                ORDER BY flight_month
                ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
            ), 0
        ), 2
    ) AS rolling_3_month_cancellation_pct

FROM monthly_summary
ORDER BY flight_month;


-- 3. Airline performance segmentation using NTILE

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
),

airline_segments AS (
    SELECT
        airline_code,
        eligible_flights,
        on_time_pct,
        avg_arrival_delay,

        NTILE(4) OVER (
            ORDER BY on_time_pct DESC, airline_code
        ) AS performance_group

    FROM airline_summary
)

SELECT
    a.airline_name,
    s.eligible_flights,
    ROUND(s.on_time_pct, 2) AS on_time_pct,
    ROUND(s.avg_arrival_delay, 2) AS avg_arrival_delay,
    s.performance_group,

    CASE
        WHEN s.performance_group = 1 THEN 'Top Tier'
        WHEN s.performance_group = 2 THEN 'Upper Middle Tier'
        WHEN s.performance_group = 3 THEN 'Lower Middle Tier'
        ELSE 'Bottom Tier'
    END AS performance_category

FROM airline_segments AS s
INNER JOIN airlines AS a
    ON s.airline_code = a.airline_code

ORDER BY s.performance_group, s.on_time_pct DESC;