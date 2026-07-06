/*==========================================================
    SECTION 3 – AIRPORT PERFORMANCE
==========================================================*/


/*==========================================================
Q1. Busiest Origin Airports
Business Question:
Which airports handle the highest number of departing flights?
==========================================================*/

SELECT
    a.airport_name,
    f.origin AS airport_code,
    COUNT(*) AS total_departures
FROM fact_flights f
JOIN dim_airport_code a
ON f.origin = a.airport_code
GROUP BY a.airport_name, f.origin
ORDER BY total_departures DESC;


/*==========================================================
Q2. Busiest Destination Airports
Business Question:
Which airports receive the highest number of arriving flights?
==========================================================*/

SELECT
    a.airport_name,
    f.dest AS airport_code,
    COUNT(*) AS total_arrivals
FROM fact_flights f
JOIN dim_airport_code a
ON f.dest = a.airport_code
GROUP BY a.airport_name, f.dest
ORDER BY total_arrivals DESC;


/*==========================================================
Q3. Airports with Highest Average Departure Delay
Business Question:
Which origin airports experience the highest departure delays?
==========================================================*/

SELECT
    a.airport_name,
    f.origin AS airport_code,
    ROUND(AVG(f.dep_delay),2) AS avg_departure_delay
FROM fact_flights f
JOIN dim_airport_code a
ON f.origin = a.airport_code
WHERE f.cancelled = 0
GROUP BY a.airport_name, f.origin
ORDER BY avg_departure_delay DESC;


/*==========================================================
Q4. Airports with Highest Average Arrival Delay
Business Question:
Which destination airports experience the highest arrival delays?
==========================================================*/

SELECT
    a.airport_name,
    f.dest AS airport_code,
    ROUND(AVG(f.arr_delay),2) AS avg_arrival_delay
FROM fact_flights f
JOIN dim_airport_code a
ON f.dest = a.airport_code
WHERE f.cancelled = 0
GROUP BY a.airport_name, f.dest
ORDER BY avg_arrival_delay DESC;


/*==========================================================
Q5. Airports with Longest Average Taxi-Out Time
Business Question:
Which origin airports have the longest average taxi-out times?
==========================================================*/

SELECT
    a.airport_name,
    f.origin AS airport_code,
    ROUND(AVG(f.taxi_out),2) AS avg_taxi_out_time
FROM fact_flights f
JOIN dim_airport_code a
ON f.origin = a.airport_code
WHERE f.cancelled = 0
GROUP BY a.airport_name, f.origin
ORDER BY avg_taxi_out_time DESC;


/*==========================================================
Q6. Airports with Longest Average Taxi-In Time
Business Question:
Which destination airports have the longest average taxi-in times?
==========================================================*/

SELECT
    a.airport_name,
    f.dest AS airport_code,
    ROUND(AVG(f.taxi_in),2) AS avg_taxi_in_time
FROM fact_flights f
JOIN dim_airport_code a
ON f.dest = a.airport_code
WHERE f.cancelled = 0
GROUP BY a.airport_name, f.dest
ORDER BY avg_taxi_in_time DESC;