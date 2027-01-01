# Dataset Information

## Source

2015 Flight Delays and Cancellations

https://www.kaggle.com/datasets/usdot/flight-delays

## Dataset Files

| File | Description | Records |
|---|---|---:|
| flights.csv | Flight operations and disruptions | 5,819,079 |
| airlines.csv | Airline reference information | 14 |
| airports.csv | Airport reference information | 322 |

## Setup Instructions

1. Download the dataset from Kaggle.
2. Extract the three CSV files into this directory.
3. Update the local file paths in SQL/02_import_data.sql.
4. Execute the database creation and import scripts.
5. Validate the imported record counts.

## Known Data Quality Issue

October flight records contain airport identifiers that
do not match the supplied airport reference table.

These 486,165 records remain in the database but are
excluded from comparable airport and route analysis.

## Repository Policy

Raw CSV and ZIP files are excluded from version control.
Users should obtain the original dataset from its source.