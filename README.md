# ✈ US Aviation Operations & Delay Analytics Dashboard

An end-to-end Business Intelligence project built using **MySQL** and **Power BI** to analyze operational performance of U.S. domestic airlines. The project transforms raw flight records into actionable business insights through SQL data modeling, advanced analytical queries, interactive dashboards, and executive-level reporting.

---

#  Table of Contents

- Project Overview
- Dataset
- Tech Stack
- SQL Development
- Power BI Dashboard
- Dashboard Pages
- Business Insights


---

#  Project Overview

This project demonstrates an end-to-end Business Intelligence workflow, beginning with raw flight data and ending with an interactive Power BI dashboard that enables users to monitor airline performance, airport efficiency, route reliability, delays, and cancellations.

## Business Problem

Airline operations involve multiple factors that directly impact customer satisfaction and operational costs, including:

- Flight delays
- Airport congestion
- Route inefficiencies
- Flight cancellations
- Airline reliability
- Delay causes

Without centralized reporting, decision-makers struggle to identify trends and prioritize operational improvements.

This dashboard provides a single source of truth for analyzing airline operational performance.


##  Project Objectives

The primary objectives of this project are to:

- Analyze airline operational performance
- Compare airlines using operational KPIs
- Identify the busiest airports
- Identify airports with the highest delays
- Analyze route efficiency
- Understand major delay causes
- Analyze cancellation trends
- Build an executive-level Power BI dashboard

---

#  Dataset

**Source**

U.S. Bureau of Transportation Statistics (BTS)

https://transtats.bts.gov/

---

### Dataset Information

| Property | Value |
|-----------|-------|
| Dataset | On-Time Performance |
| Time Period | January 2024 |
| Total Flights | 5,82,425 |
| Airlines | 10 |
| Airports | 351 |
| Routes | 6000 |

---

### Main Tables

- Fact Flights
- Airlines
- Airports
- Cancellation Codes
- State Abbreviation

---

# Tech Stack

### Database

- MySQL 8

### Business Intelligence

- Microsoft Power BI

### Query Language

- SQL


---

#  Data Cleaning

The preprocessing was performed entirely in SQL.

Cleaning tasks included:

- Removing unnecessary columns
- Standardizing column names
- Handling NULL values
- Creating foreign key relationships
- Creating reusable SQL views
- Creating derived columns
- Creating delay categories
- Appropriating data types
- Creating indexes for faster queries

---

#  Power BI Dashboard

The Power BI report connects directly to the SQL database.

The dashboard uses a clean star schema and reusable DAX measures to create interactive visualizations.

---


#  Dashboard Pages

## 1. Executive Summary

Displays overall operational performance.

Includes:

- Total Flights
- On-Time %
- Average Delay
- Cancellation Rate
- Diversion Rate
- Overall KPIs

### Screenshot

![Executive Summary](dashboard_images/01_Executive_Summary.png)

---

## 2. Airline Analysis

Compares airlines using:

- Total Flights
- Average Delay
- Cancellation Rate
- On-Time Percentage
- Airline Rankings

### Screenshot

![Airline Analysis](dashboard_images/02_Airline_Analysis.png)

---

## 3. Airport Analysis

Analyzes airport operations.

Includes:

- Busiest Airports
- Delay Distribution
- Airport Rankings
- Flight Volume

### Screenshot

![Airport Analysis](dashboard_images/03_Airport_Analysis.png)

---

## 4. Route Analysis

Analyzes route performance.

Includes:

- Busiest Routes
- Average Route Delay
- Route Rankings

### Screenshot

![Route Analysis](dashboard_images/04_Route_Analysis.png)

---

## 5. Delay Analysis

Breakdown of operational delays.

Includes:

- Carrier Delay
- Weather Delay
- NAS Delay
- Security Delay
- Late Aircraft Delay

### Screenshot

![Delay Analysis](dashboard_images/05_Delay_Analysis.png)


---

#  Business Insights

## Executive Summary

- The dataset consists of **582K scheduled flights** operated by **10 airlines** across **351 airports** in the U.S. during January 2024.
- **96.2%** of scheduled flights were completed, while **3.8%** were cancelled.
- Approximately **76.7%** of completed flights departed on time, indicating that nearly one in four flights experienced some level of delay.
- The average departure delay across all airlines was **15.4 minutes**, highlighting opportunities to improve schedule adherence.

---

## Airline Performance

- **American Airlines** operated the largest number of flights (~147K), making it the busiest airline in the dataset.
- Despite handling fewer flights, **Delta Air Lines** achieved the highest on-time performance (**80.1%**), demonstrating strong operational efficiency.
- **Alaska Airlines** recorded the highest cancellation rate (**11.9%**), significantly above the overall average of **3.8%**, suggesting greater operational disruption.
- Airlines with the largest networks were not necessarily the most punctual, indicating that operational efficiency depends on factors beyond flight volume.


---

## Airport Performance

- **Texas, California, and Florida** generated the highest flight traffic, reflecting their importance as major aviation hubs.
- Flight activity remained low during the early morning hours and increased sharply after **6 AM**, with peak traffic occurring between **9 AM and 6 PM**.
- **Hartsfield–Jackson Atlanta International Airport** was the busiest destination airport with approximately **26K arrivals**, followed closely by **Denver International Airport**.
- Even among the busiest airports, on-time performance varied considerably, suggesting that airport traffic alone does not determine operational efficiency.


---

## Route Analysis

- The project identified nearly **6,000 unique routes**, demonstrating a highly connected domestic flight network.
- The average route distance was approximately **809 miles**, indicating that the dataset primarily consists of short- to medium-haul domestic flights.
- The busiest routes carried just over **1,000 flights** during the month, highlighting consistent demand on specific city pairs.
- Certain routes experienced average arrival and departure delays exceeding **200 minutes**, indicating persistent operational bottlenecks that warrant further investigation.
- Flight cancellations were distributed across multiple routes rather than being concentrated on a single corridor, suggesting localized operational challenges.


---

## Delay Analysis

- Around **23.3%** of all flights experienced delays, meaning roughly one out of every four scheduled flights did not depart or arrive on schedule.
- **Late Aircraft Delay** accounted for the largest share of total delay minutes (**47.1%**), making aircraft rotation the primary contributor to network-wide delays.
- **Carrier Delay** was the second-largest contributor (**25.3%**), indicating that airline-controlled operational factors remain a major source of disruption.
- **Security-related delays** contributed only a negligible share of total delay minutes, suggesting minimal impact from security operations during the reporting period.
- Most flights fell into the **On-Time** category, while the number of major delays and cancellations was comparatively small, indicating generally stable system performance despite recurring operational issues.


---


#  Business Recommendations


- Improve aircraft turnaround and fleet scheduling to reduce cascading **Late Aircraft Delays**, the largest source of operational disruption.
- Benchmark operational practices from high-performing airlines such as **Delta Air Lines** to improve on-time performance across the industry.
- Conduct detailed operational reviews for airlines with unusually high cancellation rates, particularly where performance differs significantly from the industry average.
- Prioritize infrastructure and scheduling improvements on consistently delayed routes rather than applying network-wide operational changes.
- Allocate airport resources more efficiently during peak operating hours (approximately **9 AM–6 PM**) to reduce congestion and improve schedule adherence.

---


## ⭐ If you found this project interesting, consider giving it a star!