/*=========================================================
    SECTION 1 – BASIC OPERATIONAL METRICS
==========================================================*/

/*==========================================================
Q1. Total Number of Flights
Business Question:
How many flights are included in the dataset?
==========================================================*/

SELECT
    COUNT(*) AS total_flights
FROM fact_flights;

/*==========================================================
Q2. Flight Status Distribution
Business Question:
How many flights were completed versus cancelled?
==========================================================*/

SELECT
    CASE
        WHEN cancelled = 1 THEN 'Cancelled'
        ELSE 'Completed'
    END AS flight_status,
    COUNT(*) AS total_flights,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM fact_flights), 2) AS percentage
FROM fact_flights
GROUP BY cancelled
ORDER BY total_flights DESC;

/*==========================================================
Q3. Diversion Statistics
Business Question:
How many flights were diverted?
==========================================================*/

SELECT
    CASE
        WHEN diverted = 1 THEN 'Diverted'
        ELSE 'Not Diverted'
    END AS diversion_status,
    COUNT(*) AS total_flights,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM fact_flights), 2) AS percentage
FROM fact_flights
GROUP BY diverted
ORDER BY total_flights DESC;

/*==========================================================
Q4. Average Flight Delays
Business Question:
What is the average departure delay and arrival delay for
completed flights?
==========================================================*/

SELECT
    ROUND(AVG(dep_delay),2) AS avg_departure_delay_minutes,
    ROUND(AVG(arr_delay),2) AS avg_arrival_delay_minutes
FROM fact_flights
WHERE cancelled = 0;

/*==========================================================
Q5. Average Taxi Times
Business Question:
What are the average Taxi-Out and Taxi-In times for
completed flights?
==========================================================*/

SELECT
    ROUND(AVG(taxi_out),2) AS avg_taxi_out_minutes,
    ROUND(AVG(taxi_in),2) AS avg_taxi_in_minutes
FROM fact_flights
WHERE cancelled = 0;

/*==========================================================
Q6. Overall On-Time Performance
Business Question:
What percentage of completed flights arrived within
15 minutes of their scheduled arrival time?

Industry Definition:
A flight is considered "On-Time" if Arrival Delay <= 15 min.
==========================================================*/

SELECT
    COUNT(*) AS completed_flights,
    SUM(
        CASE WHEN arr_delay <= 15 THEN 1
             ELSE 0
        END
    ) AS on_time_flights,
    ROUND(
        SUM(
            CASE WHEN arr_delay <= 15 THEN 1
                 ELSE 0
            END
        ) * 100.0 / COUNT(*), 2) AS on_time_percentage
FROM fact_flights
WHERE cancelled = 0;