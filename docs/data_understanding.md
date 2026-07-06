# Understanding the dataset

We have a total of 5 different tables, each one of them providing us with information regarding the airlines. It's important to understand what they have to offer before we work on them to extract valuable insights.

## Tables we have

- **Fact Table**: T_ONTIME_MARKETING
- **Dimension Tables**: L_AIRLINE_ID, L_AIRPORT, L_CANCELLATION, L_STATE_ABR_AVIATION

### Table 1: T_ONTIME_MARKETING

- **Columns**: YEAR, QUARTER, MONTH, DAY_OF_MONTH, DAY_OF_WEEK, FL_DATE, MKT_UNIQUE_CARRIER, MKT_CARRIER, MKT_CARRIER_FL_NUM, ORIGIN_AIRPORT_ID, ORIGIN, ORIGIN_CITY_NAME, DEST_AIRPORT_ID, DEST, DEST_CITY_NAME, CRS_DEP_TIME, DEP_TIME, DEP_DELAY, TAXI_OUT, TAXI_IN, CRS_ARR_TIME, ARR_TIME, ARR_DELAY, CANCELLED, CANCELLATION_CODE, DIVERTED, AIR_TIME, DISTANCE, CARRIER_DELAY, WEATHER_DELAY, NAS_DELAY, SECURITY_DELAY, LATE_AIRCRAFT_DELAY

- **Description**: This table contains detailed information about individual commercial flights operated in the U.S for January month in the year 2024. Each row represents a single flight and includes key operational details such as the flight date, airline, origin and destination airports, scheduled and actual departure/arrival times, departure and arrival delays, cancellation and diversion status, flight distance, airtime, and delay causes (carrier, weather, air traffic, security, and late aircraft). It serves as the primary fact table for analyzing airline performance, delays, cancellations, route efficiency, and operational reliability.

- **Grain**: Each row represents one scheduled commercial flight.

### Table 2: L_AIRLINE_ID

- **Columns**: Code, Description
- **Description**: It provides us with the unique airline code along with the brand name and its abbreviation for the airline.

### Table 3: L_AIRPORT

- **Columns**: Code, Description
- **Description**: It provides us with the alphanumeric airport location identifiers along with the airport name and the city it is located in.

### Table 4: L_CANCELLATION

- **Columns**: Code, Description
- **Description**: It provides us with the 4 cancellations codes A, B, C and D along with their meanings in the aviation system.

### Table 5: L_STATE_ABR_AVIATION

- **Columns**: Code, Description
- **Description**: It provides us with the abbreviations and the geographical states they refer to.