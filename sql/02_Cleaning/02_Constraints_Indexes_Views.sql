/*==========================================================
    CONSTRAINTS, INDEXES AND VIEWS
============================================================

This script establishes relationships between tables
and creates indexes and views to improve query performance.

Operations performed:
- Add foreign key constraints
- Create indexes for analytical queries
- Create views for accessibility

==========================================================*/


/*----------------------------------------------------------
    Foreign Key Constraints
----------------------------------------------------------*/

ALTER TABLE fact_flights

ADD CONSTRAINT fk_airline_code
FOREIGN KEY (airline_code)
REFERENCES dim_airline_code (airline_code),

ADD CONSTRAINT fk_origin_airport_code
FOREIGN KEY (origin)
REFERENCES dim_airport_code (airport_code),

ADD CONSTRAINT fk_dest_airport_code
FOREIGN KEY (dest)
REFERENCES dim_airport_code (airport_code),

ADD CONSTRAINT fk_cancellation_code
FOREIGN KEY (cancellation_code)
REFERENCES dim_cancellation_code (cancellation_code),

ADD CONSTRAINT fk_origin_state_name
FOREIGN KEY (origin_state_name)
REFERENCES dim_state_abbreviation (state_code),

ADD CONSTRAINT fk_dest_state_name
FOREIGN KEY (dest_state_name)
REFERENCES dim_state_abbreviation (state_code);


/*----------------------------------------------------------
    Index Creation
----------------------------------------------------------*/

CREATE INDEX idx_fl_date
ON fact_flights (fl_date);

CREATE INDEX idx_route
ON fact_flights (origin, dest);

CREATE INDEX idx_date_origin
ON fact_flights (fl_date, origin);

CREATE INDEX idx_airline_date
ON fact_flights (airline_code, fl_date);

/*----------------------------------------------------------
    Views Creation
----------------------------------------------------------*/

-- COMPLETED FLIGHTS

CREATE VIEW vw_completed_flights AS
SELECT *
FROM fact_flights
WHERE cancelled = 0;


-- CANCELLED FLIGHTS

CREATE VIEW vw_cancelled_flights AS
SELECT *
FROM fact_flights
WHERE cancelled = 1;


-- DELAYED FLIGHTS

CREATE VIEW vw_delayed_flights AS
SELECT *
FROM fact_flights
WHERE cancelled = 0
  AND dep_delay > 15;

-- AIRLINE DELAY SUMMARY

CREATE VIEW vw_delay_summary AS
SELECT
    airline_code,
    COUNT(*) AS total_flights,
    AVG(dep_delay) AS avg_departure_delay,
    AVG(arr_delay) AS avg_arrival_delay,
    SUM(cancelled) AS cancelled_flights,
    ROUND(100 * SUM(cancelled) / COUNT(*), 2) AS cancellation_rate
FROM fact_flights
GROUP BY airline_code;