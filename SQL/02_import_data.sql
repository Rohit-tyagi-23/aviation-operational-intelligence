-- Project: Aviation Operational Intelligence
-- Purpose: Import the three source CSV files
-- Run only once on empty tables.
-- Adjust file paths according to secure_file_priv.

USE aviation_intelligence;

-- 1. Import airlines
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airlines.csv'
INTO TABLE airlines
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(airline_code, @airline_name)
SET airline_name = TRIM(TRAILING '\r' FROM @airline_name);


-- 2. Import airports
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airports.csv'
INTO TABLE airports
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(airport_code, airport_name, city, state, country,
 @latitude, @longitude)
SET
    latitude = NULLIF(@latitude, ''),
    longitude = NULLIF(TRIM(TRAILING '\r' FROM @longitude), '');


-- 3. Import flights
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/flights.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    flight_year, flight_month, flight_day, day_of_week,
    airline_code, flight_number, @tail_number,
    origin_airport, destination_airport,
    @scheduled_departure, @departure_time,
    @departure_delay, @taxi_out, @wheels_off,
    @scheduled_time, @elapsed_time, @air_time, @distance,
    @wheels_on, @taxi_in, @scheduled_arrival,
    @arrival_time, @arrival_delay,
    diverted, cancelled, @cancellation_reason,
    @air_system_delay, @security_delay, @airline_delay,
    @late_aircraft_delay, @weather_delay
)
SET
    tail_number = NULLIF(@tail_number, ''),
    scheduled_departure = NULLIF(@scheduled_departure, ''),
    departure_time = NULLIF(@departure_time, ''),
    departure_delay = NULLIF(@departure_delay, ''),
    taxi_out = NULLIF(@taxi_out, ''),
    wheels_off = NULLIF(@wheels_off, ''),
    scheduled_time = NULLIF(@scheduled_time, ''),
    elapsed_time = NULLIF(@elapsed_time, ''),
    air_time = NULLIF(@air_time, ''),
    distance = NULLIF(@distance, ''),
    wheels_on = NULLIF(@wheels_on, ''),
    taxi_in = NULLIF(@taxi_in, ''),
    scheduled_arrival = NULLIF(@scheduled_arrival, ''),
    arrival_time = NULLIF(@arrival_time, ''),
    arrival_delay = NULLIF(@arrival_delay, ''),
    cancellation_reason = NULLIF(@cancellation_reason, ''),
    air_system_delay = NULLIF(@air_system_delay, ''),
    security_delay = NULLIF(@security_delay, ''),
    airline_delay = NULLIF(@airline_delay, ''),
    late_aircraft_delay = NULLIF(@late_aircraft_delay, ''),
    weather_delay = NULLIF(TRIM(TRAILING '\r' FROM @weather_delay), '');