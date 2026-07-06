/*==========================================================
    SECTION 4 – ROUTE ANALYSIS
==========================================================*/


/*==========================================================
Q1. Most Popular Routes
Business Question:
Which routes operate the highest number of flights?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    COUNT(*) AS total_flights
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
ORDER BY total_flights DESC;


/*==========================================================
Q2. Routes with Highest Average Arrival Delay
Business Question:
Which routes experience the highest average arrival delays?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    ROUND(AVG(f.arr_delay),2) AS avg_arrival_delay
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
WHERE f.cancelled = 0
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
HAVING COUNT(*) >= 10
ORDER BY avg_arrival_delay DESC;


/*==========================================================
Q3. Routes with Highest Average Departure Delay
Business Question:
Which routes experience the highest average departure delays?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    ROUND(AVG(f.dep_delay),2) AS avg_departure_delay
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
WHERE f.cancelled = 0
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
HAVING COUNT(*) >= 10
ORDER BY avg_departure_delay DESC;


/*==========================================================
Q4. Longest Routes by Average Air Time
Business Question:
Which routes have the longest average flight duration?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    ROUND(AVG(f.air_time),2) AS avg_air_time
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
WHERE f.cancelled = 0
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
HAVING COUNT(*) >= 10
ORDER BY avg_air_time DESC;


/*==========================================================
Q5. Longest Routes by Distance
Business Question:
Which routes cover the greatest average distance?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    ROUND(AVG(f.distance),2) AS avg_distance
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
HAVING COUNT(*) >= 10
ORDER BY avg_distance DESC;


/*==========================================================
Q6. Most Efficient High-Traffic Routes
Business Question:
Among frequently operated routes (50+ flights), which have
the lowest average arrival delay?
==========================================================*/

SELECT
    f.origin,
    ao.airport_name AS origin_airport,
    f.dest,
    ad.airport_name AS destination_airport,
    COUNT(*) AS total_flights,
    ROUND(AVG(f.arr_delay),2) AS avg_arrival_delay
FROM fact_flights f
JOIN dim_airport_code ao
ON f.origin = ao.airport_code
JOIN dim_airport_code ad
ON f.dest = ad.airport_code
WHERE f.cancelled = 0
GROUP BY
    f.origin,
    ao.airport_name,
    f.dest,
    ad.airport_name
HAVING COUNT(*) >= 50
ORDER BY avg_arrival_delay ASC;