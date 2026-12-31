-- Aviation Operational Intelligence
-- Day 9: Indexing and Query Optimization

USE aviation_intelligence;


-- 1. Inspect existing indexes

SHOW INDEX FROM flights;


-- 2. Create composite index
-- Execute once on a fresh database.
-- Skip this statement if the index already exists.

CREATE INDEX idx_origin_destination
ON flights(origin_airport, destination_airport);


-- 3. Baseline simulation after index creation

SELECT COUNT(flight_id) AS total_flights
FROM flights
IGNORE INDEX (idx_origin_destination)
WHERE origin_airport = 'JFK'
    AND destination_airport = 'LAX';


-- 4. Optimized query

SELECT COUNT(flight_id) AS total_flights
FROM flights
WHERE origin_airport = 'JFK'
    AND destination_airport = 'LAX';


-- 5. Execution plan without the composite index

EXPLAIN
SELECT COUNT(flight_id) AS total_flights
FROM flights
IGNORE INDEX (idx_origin_destination)
WHERE origin_airport = 'JFK'
    AND destination_airport = 'LAX';


-- 6. Execution plan with the composite index

EXPLAIN
SELECT COUNT(flight_id) AS total_flights
FROM flights
WHERE origin_airport = 'JFK'
    AND destination_airport = 'LAX';


-- 7. Inspect actual execution performance

EXPLAIN ANALYZE
SELECT COUNT(flight_id) AS total_flights
FROM flights
WHERE origin_airport = 'JFK'
    AND destination_airport = 'LAX';


-- Recorded original benchmark:
-- Before indexing: 8.312 seconds
-- After indexing:  0.047 seconds
-- Observed execution time reduction: 99.43%
-- Observed speedup: 176.85x
-- Estimated rows before: 5,677,092
-- Estimated rows after: 22,514
-- Indexed query result: 12,016 flights
--
-- Timings depend on hardware, caching and workload.