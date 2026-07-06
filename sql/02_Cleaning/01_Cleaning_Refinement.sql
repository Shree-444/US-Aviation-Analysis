/*==========================================================
    CLEANING AND REFINEMENT
============================================================

This script performs database cleaning and refinements after the
initial database creation.

Operations performed:
- Clean airline names
- Update primary keys
- Remove redundant columns
- Rename columns

Derived columns created:
- Airline codes
- State names
- Weekday name
- Delay category
- Flight status
- Departure hour
- Arrival hour

==========================================================*/


/*----------------------------------------------------------
    Airline Dimension Cleanup
----------------------------------------------------------*/

-- Add airline code column

ALTER TABLE dim_airline_code
ADD COLUMN airline_code CHAR(3);

-- Extract airline code

UPDATE dim_airline_code
SET airline_code = TRIM(SUBSTRING_INDEX(airline_name, ':', -1));

-- Remove airline code from airline name

UPDATE dim_airline_code
SET airline_name = TRIM(SUBSTRING_INDEX(airline_name, ':', 1));

-- Update primary key

ALTER TABLE dim_airline_code
DROP PRIMARY KEY;

ALTER TABLE dim_airline_code
MODIFY COLUMN airline_code CHAR(3) PRIMARY KEY;


/*----------------------------------------------------------
    Flight Fact Table Cleanup
----------------------------------------------------------*/

-- Remove redundant columns

ALTER TABLE fact_flights
DROP COLUMN mkt_unique_carrier;

-- Rename airline column

ALTER TABLE fact_flights
RENAME COLUMN mkt_carrier TO airline_code;


/*----------------------------------------------------------
    Origin & Destination State Extraction
----------------------------------------------------------*/



ALTER TABLE fact_flights
ADD COLUMN origin_state_name VARCHAR(100)
AFTER origin_city_name;

ALTER TABLE fact_flights
ADD COLUMN dest_state_name VARCHAR(100)
AFTER dest_city_name;

-- Split origin city and state

UPDATE fact_flights
SET origin_state_name = TRIM(SUBSTRING_INDEX(origin_city_name, ',', -1));

UPDATE fact_flights
SET origin_city_name = TRIM(SUBSTRING_INDEX(origin_city_name, ',', 1));

-- Split destination city and state

UPDATE fact_flights
SET dest_state_name = TRIM(SUBSTRING_INDEX(dest_city_name, ',', -1));

UPDATE fact_flights
SET dest_city_name = TRIM(SUBSTRING_INDEX(dest_city_name, ',', 1));

/*----------------------------------------------------------
    Weekday Name Extraction
----------------------------------------------------------*/

-- Add weekday column

ALTER TABLE fact_flights
ADD COLUMN weekday_name VARCHAR(20);

-- Update weekday column

UPDATE fact_flights
SET weekday_name =
DAYNAME(fl_date);

/*----------------------------------------------------------
    Delay Category Creation
----------------------------------------------------------*/

-- Add Delay category column

ALTER TABLE fact_flights
ADD COLUMN delay_category VARCHAR(30);

-- Create delay categories

UPDATE fact_flights
SET delay_category =
CASE

WHEN cancelled = 1
THEN 'Cancelled'

WHEN dep_delay <= 0
THEN 'On Time'

WHEN dep_delay <= 15
THEN 'Minor Delay'

WHEN dep_delay <= 60
THEN 'Moderate Delay'

ELSE 'Major Delay'

END;

/*----------------------------------------------------------
    Departure hour column
----------------------------------------------------------*/

-- Add dept hour column

ALTER TABLE fact_flights
ADD COLUMN dep_hour INT;

-- Update column

UPDATE fact_flights
SET dep_hour = crs_dep_time DIV 100;

/*----------------------------------------------------------
    Arrival hour column
----------------------------------------------------------*/

-- Add arrival hour column

ALTER TABLE fact_flights
ADD COLUMN arr_hour INT;

-- Update column

UPDATE fact_flights
SET arr_hour = crs_arr_time DIV 100;

/*----------------------------------------------------------
    Flight status column
----------------------------------------------------------*/

-- Add flight status column

ALTER TABLE fact_flights
ADD COLUMN flight_status VARCHAR(20);

-- Update flight status column

UPDATE fact_flights
SET flight_status =
CASE

WHEN cancelled = 1 THEN 'Cancelled'

WHEN diverted = 1 THEN 'Diverted'

ELSE 'Completed'

END;