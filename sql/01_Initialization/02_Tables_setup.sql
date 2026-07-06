/*
---------------------------------------
Creating Tables
---------------------------------------
*/
CREATE TABLE fact_flights (
    year SMALLINT,
    quarter TINYINT,
    month TINYINT,
    day_of_month TINYINT,
    day_of_week TINYINT,
    fl_date DATE,
    mkt_unique_carrier CHAR(2),
    mkt_carrier CHAR(2),
    mkt_carrier_fl_num INT,
    origin_airport_id INT,
    origin CHAR(3),
    origin_city_name VARCHAR(100),
    dest_airport_id INT,
    dest CHAR(3),
    dest_city_name VARCHAR(100),
    crs_dep_time SMALLINT,
    dep_time SMALLINT,
    dep_delay SMALLINT,
    taxi_out SMALLINT,
    taxi_in SMALLINT,
    crs_arr_time SMALLINT,
    arr_time SMALLINT,
    arr_delay SMALLINT,
    cancelled BOOLEAN,
    cancellation_code CHAR(1),
    diverted BOOLEAN,
    air_time SMALLINT,
    distance SMALLINT,
    carrier_delay SMALLINT,
    weather_delay SMALLINT,
    nas_delay SMALLINT,
    security_delay SMALLINT,
    late_aircraft_delay SMALLINT
);

CREATE TABLE dim_airline_code(
	airline_id INT PRIMARY KEY,
    airline_name VARCHAR(100)
);

CREATE TABLE dim_airport_code(
	airport_code CHAR(3) PRIMARY KEY,
    airport_name VARCHAR(100)
);

CREATE TABLE dim_cancellation_code(
	cancellation_code CHAR(1) PRIMARY KEY,
    cancellation_reason VARCHAR(100)
);

CREATE TABLE dim_state_abbreviation(
	state_code CHAR(2) PRIMARY KEY,
    state_name VARCHAR(100)
);
