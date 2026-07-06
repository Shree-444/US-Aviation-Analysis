/*==========================================================
    SECTION 2 – AIRLINE PERFORMANCE
==========================================================*/

/*==========================================================
Q1. Flights Operated by Each Airline
Business Question:
Which airlines operate the highest number of flights?
==========================================================*/

SELECT
    a.airline_name,
    COUNT(*) AS total_flights
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
GROUP BY a.airline_name
ORDER BY total_flights DESC;

/*==========================================================
Q2. Average Arrival Delay by Airline
Business Question:
Which airlines experience the highest average arrival delay?
==========================================================*/

SELECT
    a.airline_name,
    ROUND(AVG(f.arr_delay),2) AS avg_arrival_delay
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
WHERE f.cancelled = 0
GROUP BY a.airline_name
ORDER BY avg_arrival_delay DESC;

/*==========================================================
Q3. Average Departure Delay by Airline
Business Question:
Which airlines experience the highest average departure delay?
==========================================================*/

SELECT
    a.airline_name,
    ROUND(AVG(f.dep_delay),2) AS avg_departure_delay
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
WHERE f.cancelled = 0
GROUP BY a.airline_name
ORDER BY avg_departure_delay DESC;

/*==========================================================
Q4. On-Time Performance by Airline
Business Question:
Which airlines have the highest percentage of on-time arrivals?
==========================================================*/

SELECT
    a.airline_name,
    ROUND(
        100.0 * SUM(CASE WHEN f.arr_delay <= 0 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS on_time_percentage
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
WHERE f.cancelled = 0
GROUP BY a.airline_name
ORDER BY on_time_percentage DESC;

/*==========================================================
Q5. Average Taxi-Out Time by Airline
Business Question:
Which airlines spend the most time taxiing before takeoff?
==========================================================*/

SELECT
    a.airline_name,
    ROUND(AVG(f.taxi_out),2) AS avg_taxi_out_time
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
WHERE f.cancelled = 0
GROUP BY a.airline_name
ORDER BY avg_taxi_out_time DESC;

/*==========================================================
Q6. Most Reliable Airlines
Business Question:
Rank airlines by lowest average arrival delay.
==========================================================*/

SELECT
    a.airline_name,
    ROUND(AVG(f.arr_delay),2) AS avg_arrival_delay
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
WHERE f.cancelled = 0
GROUP BY a.airline_name
ORDER BY avg_arrival_delay ASC
LIMIT 5;