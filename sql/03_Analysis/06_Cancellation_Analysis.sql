/*==========================================================
    SECTION 6 – CANCELLATION ANALYSIS
==========================================================*/


/*==========================================================
Q1. Cancellation Reasons
Business Question:
What are the primary reasons for flight cancellations?
==========================================================*/

SELECT
    c.cancellation_reason,
    COUNT(*) AS total_cancellations,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (),2) AS percentage
FROM fact_flights f
JOIN dim_cancellation_code c
ON f.cancellation_code = c.cancellation_code
WHERE f.cancelled = 1
GROUP BY
    c.cancellation_reason
ORDER BY total_cancellations DESC;


/*==========================================================
Q2. Airlines with Highest Cancellation Rate
Business Question:
Which airlines cancel the highest percentage of flights?
==========================================================*/

SELECT
    a.airline_name,
    COUNT(*) AS total_flights,
    SUM(f.cancelled) AS cancelled_flights,
    ROUND(100 * SUM(f.cancelled) / COUNT(*),2) AS cancellation_rate
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
GROUP BY
    a.airline_name
HAVING cancelled_flights > 0
ORDER BY cancellation_rate DESC;


/*==========================================================
Q3. Origin Airports with Highest Cancellation Rate
Business Question:
Which airports experience the highest percentage of
flight cancellations?
==========================================================*/

SELECT
    f.origin,
    a.airport_name AS origin_airport,
    COUNT(*) AS total_flights,
    SUM(f.cancelled) AS cancelled_flights,
    ROUND(100 * SUM(f.cancelled) / COUNT(*),2) AS cancellation_rate
FROM fact_flights f
JOIN dim_airport_code a
ON f.origin = a.airport_code
GROUP BY
    f.origin,
    a.airport_name
HAVING cancelled_flights > 0
ORDER BY cancellation_rate DESC;


/*==========================================================
Q4. Cancellation Rate by Day of Week
Business Question:
Are cancellations more frequent on certain days?
==========================================================*/

SELECT
    weekday_name,
    COUNT(*) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    ROUND(100 * SUM(cancelled) / COUNT(*),2) AS cancellation_rate
FROM fact_flights
GROUP BY
    day_of_week,
    weekday_name
ORDER BY day_of_week;


/*==========================================================
Q5. Most Common Cancellation Reason by Airline
Business Question:
What is the most frequent cancellation reason for each airline?
==========================================================*/

SELECT
    a.airline_name,
    c.cancellation_reason,
    COUNT(*) AS total_cancellations
FROM fact_flights f
JOIN dim_airline_code a
ON f.airline_code = a.airline_code
JOIN dim_cancellation_code c
ON f.cancellation_code = c.cancellation_code
WHERE f.cancelled = 1
GROUP BY
    a.airline_name,
    c.cancellation_reason
ORDER BY
    a.airline_name,
    total_cancellations DESC;


/*==========================================================
Q6. Cancellation Rate by Departure Hour
Business Question:
During which scheduled departure hours are cancellations
most common?
==========================================================*/

SELECT
    dep_hour,
    COUNT(*) AS total_flights,
    SUM(cancelled) AS cancelled_flights,
    ROUND(100 * SUM(cancelled) / COUNT(*),2) AS cancellation_rate
FROM fact_flights
GROUP BY dep_hour
HAVING cancelled_flights > 0
ORDER BY cancellation_rate DESC;