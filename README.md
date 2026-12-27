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
- [ ] Advanced SQL analysis
- [ ] Data cleaning and quality checks
- [ ] Views and query optimization
- [ ] Power BI dashboard
- [ ] Final insights and documentation