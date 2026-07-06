/*==========================================================
    SECTION 5 – DELAY ANALYSIS
==========================================================*/


/*==========================================================
Q1. Flight Distribution by Departure Hour
Business Question:
During which hours of the day are the most flights scheduled?
==========================================================*/

SELECT
    dep_hour,
    COUNT(*) AS total_flights
FROM fact_flights
GROUP BY dep_hour
ORDER BY total_flights desc;


/*==========================================================
Q2. Average Departure Delay by Departure Hour
Business Question:
At what time of day do flights experience the highest
departure delays?
==========================================================*/

SELECT
    dep_hour,
    ROUND(AVG(dep_delay),2) AS avg_departure_delay
FROM fact_flights
WHERE cancelled = 0
GROUP BY dep_hour
ORDER BY avg_departure_delay DESC;


/*==========================================================
Q3. Delay Category Distribution
Business Question:
How are completed flights distributed across delay categories?
==========================================================*/

SELECT
    delay_category,
    COUNT(*) AS total_flights,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (),2) AS percentage
FROM fact_flights
WHERE cancelled = 0
GROUP BY delay_category
ORDER BY total_flights DESC;


/*==========================================================
Q4. Average Arrival Delay by Day of Week
Business Question:
Which day of the week experiences the highest arrival delays?
==========================================================*/

SELECT
    weekday_name,
    ROUND(AVG(arr_delay),2) AS avg_arrival_delay
FROM fact_flights
WHERE cancelled = 0
GROUP BY weekday_name, day_of_week
ORDER BY avg_arrival_delay desc;


/*==========================================================
Q5. Delay Performance by Delay Category
Business Question:
What is the average arrival delay within each delay category?
==========================================================*/

SELECT
    delay_category,
    COUNT(*) AS total_flights,
    ROUND(AVG(arr_delay),2) AS avg_arrival_delay
FROM fact_flights
WHERE cancelled = 0
GROUP BY delay_category
ORDER BY avg_arrival_delay DESC;


/*==========================================================
Q6. Peak Delay Hours
Business Question:
Which departure hours have the worst average departure delays?
(Only considering hours with at least 100 flights.)
==========================================================*/

SELECT
    dep_hour,
    COUNT(*) AS total_flights,
    ROUND(AVG(dep_delay),2) AS avg_departure_delay
FROM fact_flights
WHERE cancelled = 0
GROUP BY dep_hour
HAVING COUNT(*) >= 100
ORDER BY avg_departure_delay DESC;