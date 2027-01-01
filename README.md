# Aviation Operational Intelligence & Flight Reliability Analytics

## Project Overview

An end-to-end data analytics project focused on evaluating
airline reliability, airport performance, flight delays,
cancellations, and operational inefficiencies using MySQL
and Power BI.

## Dataset

2015 Flight Delays and Cancellations — US Department of
Transportation, Bureau of Transportation Statistics.

[Dataset Source](https://www.kaggle.com/datasets/usdot/flight-delays)

| Dataset | Records |
|---|---:|
| Airlines | 14 |
| Airports | 322 |
| Flights | 5,819,079 |
| Total | 5,819,415 |

## Tools and Technologies

- MySQL Server 8.0
- MySQL Workbench
- Power BI
- Git and GitHub

## Analytical Objectives

- Airline reliability and on-time performance
- Airport and route performance analysis
- Flight delay and cancellation analysis
- Analysis of recorded delay causes
- Seasonal and monthly performance trends
- Airline benchmarking
- Advanced SQL and query optimization
- Interactive Power BI dashboards

## Repository Structure

| File | Description |
|---|---|
| SQL/01_create_schema.sql | Database and table creation |
| SQL/02_import_data.sql | CSV ingestion and null handling |
| SQL/03_validate_data.sql | Initial data validation |
| SQL/04_exploratory_data_analysis.sql | Flight statistics, monthly trends and airline reliability |

## Setup Instructions

1. Download and extract the dataset from Kaggle.
2. Install MySQL Server 8.0 and MySQL Workbench.
3. Execute `01_create_schema.sql`.
4. Check the MySQL import directory using
   `SHOW VARIABLES LIKE 'secure_file_priv';`.
5. Copy the CSV files into the permitted directory and
   adjust the import script paths if necessary.
6. Increase the Workbench connection read timeout
   to 600 seconds for bulk loading.
7. Execute `02_import_data.sql` once on empty tables.
8. Execute `03_validate_data.sql` to verify the import.

Raw datasets are excluded from this repository.

## Data Quality Considerations

- Missing numeric values are preserved as NULL.
- Flight records use an auto-generated primary key.
- Inconsistent airport identifiers require validation
  before enforcing foreign key constraints.
- The dataset represents historical US domestic
  flight operations in 2015.

## Initial Findings

- Analyzed 5,819,079 flight records across 14 airlines.
- Recorded 89,884 cancellations (1.54%) and 15,187
  diversions (0.26%).
- Average recorded arrival delay was 4.41 minutes.
- July recorded the highest flight volume at 520,718 flights.
- February had the highest cancellation rate at 4.78%,
  while September had the lowest at 0.45%.
- Hawaiian Airlines achieved the highest on-time arrival
  rate at 88.67%, compared with Spirit Airlines at 70.29%.
- The dataset contains 628 unique origin identifiers and
  629 destination identifiers against 322 airport reference
  records, highlighting a data consistency issue.

### Metric Definition

On-time arrival means arriving less than 15 minutes late.
Cancelled flights, diverted flights and flights with missing
arrival delays are excluded from the on-time calculation.

These findings represent historical 2015 operations and
do not establish the causes of performance differences.

## Project Progress

- [x] Database design
- [x] Dataset ingestion
- [x] Initial record-count validation
- [x] Exploratory data analysis
- [x] Relational analysis and relationship validation
- [x] Flight disruption classification and benchmark analysis
- [x] Data quality assessment and date preparation
- [x] Weekday operational performance analysis
- [x] Airline performance ranking and monthly consistency analysis
- [x] Temporal trend and rolling cancellation analysis
- [x] Airline performance segmentation
- [x] Advanced SQL analysis
- [x] Airline reliability scoring
- [x] Delay cause contribution analysis
- [x] Route and airport disruption analysis
- [x] Views and query optimization
- [x] Reusable analytical reporting views
- [x] Composite indexing and execution plan benchmarking
- [x] Data quality checks and documented handling of inconsistencies
- [x] Final SQL validation
- [x] Final insights and SQL documentation
- [x] Power BI dashboard

## Relational Analysis and Data Quality

### Relationship Validation

| Relationship | Matched Records | Match Rate |
|---|---:|---:|
| Flights - Airlines | 5,819,079 | 100% |
| Flights - Origin Airports | 5,332,914 | 91.65% |
| Flights - Destination Airports | 5,332,914 | 91.65% |

### Data Quality Findings

- Identified 486,165 flights in October with
  unmatched origin and destination airport identifiers.
- Numeric airport identifiers could not be matched
  directly with the three-letter airport reference codes.
- All other months achieved 100% airport matching.
- All original flight records have been retained.
- Airport-level analysis excludes unmatched records
  until a reliable identifier mapping is established.

### Airport Performance Insights

Based on matched records, excluding October:

- Atlanta recorded the highest scheduled departure
  volume with 346,836 flights.
- Chicago O'Hare recorded the highest average
  departure delay among the ten busiest airports
  at 14.15 minutes.
- Minneapolis recorded the lowest average departure
  delay among these ten airports at 7.26 minutes.

### SQL Techniques Applied

- INNER JOIN
- LEFT JOIN
- Multiple-table JOINs
- Anti JOIN for data quality validation
- Table aliases
- Aggregation across related tables
- GROUP BY and HAVING with JOINs

## Flight Disruption and Benchmark Analysis

### Flight Operational Status

| Flight Status | Total Flights | Percentage |
|---|---:|---:|
| On Time | 4,650,569 | 79.92% |
| Delayed | 1,063,439 | 18.28% |
| Cancelled | 89,884 | 1.54% |
| Diverted | 15,187 | 0.26% |
| Total | 5,819,079 | 100% |

### Key Findings

- The on-time arrival rate among eligible flights
  was 81.39%.
- Six of the fourteen airlines exceeded the overall
  average departure delay.
- Spirit Airlines recorded the highest average
  departure delay at 15.94 minutes, followed by
  United Airlines at 14.44 minutes.
- Eleven airlines recorded more than 100,000 flights.
- Consolidating origin and destination identifiers
  returned 629 unique raw airport identifiers,
  including numeric and alphabetic codes.

### Metric Definitions

- Delayed flights arrived at least 15 minutes late.
- Flight status percentages use all scheduled flights
  as the denominator.
- The eligible on-time arrival rate excludes cancelled,
  diverted and missing-arrival-delay records.
- Departure delay benchmarking includes all records
  with non-null departure delays.

### SQL Techniques Applied

- CASE WHEN
- UNION and UNION ALL
- Scalar subqueries
- Multi-row subqueries
- Correlated subqueries
- Benchmark-based filtering
- Conditional flight categorization

## Data Quality and Date Analysis

### Missing Data Assessment

| Flight Status | Missing Departure Delay | Missing Arrival Delay | Missing Tail Number |
|---|---:|---:|---:|
| Not Cancelled or Diverted | 0 | 0 | 0 |
| Cancelled | 86,153 | 89,884 | 14,721 |
| Diverted | 0 | 15,187 | 0 |
| Total | 86,153 | 105,071 | 14,721 |

### Data Preparation Strategy

- Preserved all 5,819,079 original flight records.
- Confirmed that missing delay and aircraft identifier
  values occur among disrupted flights.
- Retained missing delay values rather than replacing
  them with zero.
- Constructed flight dates from separate year, month
  and day columns using STR_TO_DATE and CTEs.
- Preserved unresolved airport identifiers pending
  a reliable mapping.

### Weekday Operational Performance

| Weekday | Total Flights | Cancelled Flights | Cancellation Rate |
|---|---:|---:|---:|
| Monday | 865,543 | 21,073 | 2.43% |
| Tuesday | 844,600 | 15,072 | 1.78% |
| Wednesday | 855,897 | 10,729 | 1.25% |
| Thursday | 872,521 | 12,291 | 1.41% |
| Friday | 862,209 | 8,805 | 1.02% |
| Saturday | 700,545 | 8,749 | 1.25% |
| Sunday | 817,764 | 13,165 | 1.61% |

### Key Findings

- Monday recorded the highest cancellation rate
  at 2.43%.
- Friday recorded the lowest cancellation rate
  at 1.02%.
- Thursday recorded the highest scheduled flight
  volume with 872,521 flights.
- All 5,714,008 non-cancelled and non-diverted
  flights had complete departure delay, arrival
  delay and tail number information.

### SQL Techniques Applied

- String functions
- Numeric functions
- Date functions
- NULL handling
- Data quality assessment
- Common Table Expressions (CTEs)
- Date-based operational analysis

## Airline Performance Ranking and Consistency

Window functions were used to evaluate annual airline
performance and monthly operational consistency.

### Key Findings

- Hawaiian Airlines ranked first annually with an
  on-time arrival rate of 88.67%.
- Spirit Airlines ranked last at 70.29%.
- The difference between the highest and lowest
  on-time rates was 18.38 percentage points.
- Alaska, Delta and Hawaiian ranked among the top
  three in 10 out of 12 months.
- Alaska achieved the best average monthly rank of 2.33.
- US Airways had only six eligible months observed.

### Methodology

- Rankings exclude cancelled, diverted and flights
  with missing arrival delays.
- Monthly rankings are calculated independently.
- Average monthly ranks give equal weight to each
  observed month.
- Rankings measure punctuality, not overall reliability.

### SQL Concepts Applied

- Window functions
- OVER()
- PARTITION BY
- DENSE_RANK()
- Common Table Expressions (CTEs)
- Conditional aggregation

## Temporal Trend and Performance Segmentation

Advanced window functions were applied to analyse
monthly flight volumes, cancellation trends and
relative airline punctuality.

### Monthly Flight Volume Analysis

- March recorded the highest month-over-month
  flight volume growth of 17.50%.
- September experienced the largest monthly
  decline of 8.93%.
- July recorded the highest monthly flight volume
  with 520,718 flights.
- The cumulative annual flight count reached
  5,819,079.

### Cancellation Trend Analysis

- February recorded the highest monthly
  cancellation rate of 4.78%.
- March experienced the largest monthly reduction
  of 2.60 percentage points.
- November recorded the lowest three-month
  rolling cancellation rate of 0.64%.
- The rolling cancellation rate increased to
  1.05% in December.

### Airline Performance Segmentation

| Performance Tier | Airlines |
|---|---|
| Top Tier | Hawaiian, Alaska, Delta, American |
| Upper Middle Tier | SkyWest, US Airways, Southwest, Virgin America |
| Lower Middle Tier | Atlantic Southeast, United, American Eagle |
| Bottom Tier | JetBlue, Frontier, Spirit |

### Methodology and Limitations

- Month-over-month changes compare consecutive
  months within the historical 2015 dataset.
- Rolling cancellation rates are calculated using
  cumulative cancellations divided by total flight
  volume within each rolling window.
- January and February use partial rolling windows.
- Airline segmentation uses NTILE(4) to create
  four approximately equal-sized groups.
- Airline tiers represent relative punctuality
  among eligible flights, not industry-standard
  classifications or comprehensive reliability.
- Flight volume is not a direct measure of
  passenger demand.

### SQL Concepts Applied

- LAG()
- NTILE()
- Running totals
- Rolling calculations
- Window frames
- Month-over-month percentage change
- Common Table Expressions
- Conditional categorisation

## Reliability Scoring and Disruption Analysis

The analysis evaluates airline operational reliability,
recorded delay causes, route-level disruptions and
airport departure performance.

### Airline Reliability

- Hawaiian Airlines achieved the highest reliability
  score of 88.40, followed by Alaska at 86.42
  and Delta at 85.89.
- Spirit Airlines recorded the lowest score of 68.98.
- American Eagle recorded the highest cancellation
  rate of 5.10%.
- Virgin America improved from eighth in punctuality
  ranking to fifth in overall reliability ranking.

### Delay Cause Contribution

| Delay Cause | Delay Minutes | Contribution |
|---|---:|---:|
| Late Aircraft | 24,961,931 | 39.84% |
| Airline | 20,172,956 | 32.20% |
| Air System | 14,335,762 | 22.88% |
| Weather | 3,100,233 | 4.95% |
| Security | 80,985 | 0.13% |

Late aircraft and airline-related delays accounted
for approximately 72.04% of recorded cause-specific
delay minutes.

### Route-Level Disruption

- JFK-DCA recorded the highest cancellation rate
  of 10.58% among qualifying routes.
- RDU-LGA followed at 10.49%.
- LaGuardia appeared in seven of the ten routes
  with the highest cancellation rates.

### Airport Operational Performance

- Chicago O'Hare recorded the highest average
  departure delay of 14.15 minutes among
  qualifying airports.
- Newark followed at 13.64 minutes.
- Baltimore recorded an average departure delay
  of 13.34 minutes.

### Operational Recommendations

- Investigate aircraft turnaround and scheduling
  processes associated with late aircraft delays.
- Prioritise investigation of frequently disrupted
  routes involving LaGuardia.
- Examine departure operations at airports with
  consistently high recorded delays.

### Methodology and Limitations

- Reliability score equals on-time completed flights
  divided by all scheduled flights, multiplied by 100.
- Cancelled, diverted and delayed flights do not
  contribute to the reliability numerator.
- This is a project-defined operational metric,
  not an official airline reliability or safety score.
- Delay contributions represent recorded attributed
  minutes, not percentages of all flights.
- Route and airport analyses exclude October because
  its airport identifiers remain unmatched.
- Routes require at least 1,000 scheduled flights.
- Airport analysis requires at least 10,000
  recorded departure-delay observations.
- These thresholds are analytical design choices.
- Findings describe historical 2015 operations
  and do not establish causal relationships.

### SQL Concepts Applied

- Conditional aggregation
- KPI calculation
- Reliability scoring
- Common Table Expressions
- DENSE_RANK()
- UNION ALL
- Aggregate window functions
- Multiple-table JOINs
- Route and airport segmentation

## Final Project Summary

The SQL analytical pipeline is complete and includes
database design, data validation, exploratory analysis,
advanced SQL analytics, operational reliability scoring,
reusable reporting views and performance optimization.

### Final Validated KPIs

| Metric | Value |
|---|---:|
| Total Flights | 5,819,079 |
| Airlines | 14 |
| Airport Reference Records | 322 |
| On-Time Flights | 4,650,569 |
| Eligible Flights | 5,714,008 |
| On-Time Arrival Rate | 81.39% |
| Operational Reliability Score | 79.92 |
| Average Arrival Delay | 4.41 minutes |
| Cancelled Flights | 89,884 |
| Cancellation Rate | 1.54% |
| Diverted Flights | 15,187 |
| Diversion Rate | 0.26% |

### Principal Business Insights

- Hawaiian Airlines achieved the highest project-defined
  reliability score of 88.40.
- Spirit Airlines recorded the lowest score of 68.98.
- February experienced the highest monthly cancellation
  rate of 4.78%.
- Late aircraft and airline-related delays accounted for
  approximately 72.04% of recorded cause-specific delay
  minutes.
- LaGuardia appeared in seven of the ten qualifying
  routes with the highest cancellation rates.
- Composite indexing reduced the measured execution
  time of a selective route query from 8.312 seconds
  to 0.047 seconds.

### Final Data Quality Assessment

- Original database record counts were preserved.
- Final operational KPIs were verified.
- 5,332,914 flights were matched to airport references.
- 486,165 October records remain unmatched.
- Airport and route analysis covers 91.65% of the
  original flight records.
- Missing operational observations were not artificially
  replaced with zero.
- All four analytical views were individually tested.
- A combined full-view reconciliation exceeded the
  query timeout and was not completed.

### Reproducing the Project

1. Download the original dataset using Data/README.md.
2. Execute 01_create_schema.sql.
3. Configure and execute 02_import_data.sql once.
4. Execute 03_validate_data.sql.
5. Execute analysis scripts 04 through 10.
6. Create reporting views using 11_create_analytical_views.sql.
7. Create and benchmark the composite index using
   12_indexing_and_query_optimization.sql.
8. Execute 13_final_validation.sql.

Do not repeat data ingestion or index creation on an
already configured database without checking its state.

### Future Enhancements

- Resolve October airport identifiers using a verified
  airport identifier mapping.
- Complete the Power BI visualization layer.
- Evaluate materialized summary tables for expensive
  reporting queries.

### Conclusion

This project demonstrates an end-to-end SQL-based
analytical workflow using over 5.8 million historical
flight records, combining relational analysis,
operational KPIs, business insights and measurable
query optimization.
The findings describe historical 2015 operations and
should not be interpreted as current airline performance.

## Power BI Dashboard

The Power BI report connects to the MySQL analytical and reporting layer to visualize historical aviation operations through four interactive report pages.

### 1. Executive Overview

Provides an overview of flight volume, operational reliability, on-time performance, cancellations, and monthly trends.

![Executive Overview](Docs/Dashboard%20Screenshots/01_executive_overview.png)

### 2. Airline Performance

Compares 14 airlines by reliability, cancellation rates, and average arrival delays.

![Airline Performance](Docs/Dashboard%20Screenshots/02_airline_performance.png)

### 3. Airport & Route Performance

Analyzes departure delays across airports and cancellation rates across high-volume flight routes.

October is excluded from airport and route analysis due to unmatched airport identifiers.

![Airport and Route Performance](Docs/Dashboard%20Screenshots/03_airport_route_performance.png)

### 4. Flight Disruption Analysis

Analyzes monthly cancellations, diversions, and the contribution of five recorded delay causes.

![Flight Disruption Analysis](Docs/Dashboard%20Screenshots/04_flight_disruption_analysis.png)

## Power BI Reporting Layer Optimization

Precomputed MySQL reporting tables were introduced to avoid repeatedly executing expensive aggregation queries during Power BI imports.

| Reporting Table | Rows | Creation Time |
|---|---:|---:|
| bi_route_performance | 4,693 | 126.953 seconds |
| bi_airport_performance | 322 | 98.562 seconds |
| bi_delay_causes | 5 | 15.515 seconds |

Subsequent validation and ranking queries displayed an execution time of 0.000 seconds in MySQL Workbench.

These measurements describe the tested local environment and do not guarantee identical performance on other systems.

The reporting tables represent historical data snapshots and require rebuilding if the source dataset changes.

The reproducible SQL implementation is available in `SQL/14_create_bi_reporting_tables.sql`.

## Future Enhancements

- Resolve October airport identifier inconsistencies
  to enable full-year airport and route analysis.