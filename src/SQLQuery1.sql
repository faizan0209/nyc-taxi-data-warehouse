CREATE DATABASE nyc_taxi_dw;
USE nyc_taxi_dw;

CREATE TABLE datetime_dim (
    datetime_id INT PRIMARY KEY,
    tpep_pickup_datetime DATETIME,
    pick_hour INT,
    pick_day INT,
    pick_month INT,
    pick_year INT,
    pick_weekday INT,
    tpep_dropoff_datetime DATETIME,
    drop_hour INT,
    drop_day INT,
    drop_month INT,
    drop_year INT,
    drop_weekday INT
);

CREATE TABLE passenger_count_dim (
    passenger_count_id INT PRIMARY KEY,
    passenger_count INT
);

CREATE TABLE trip_distance_dim (
    trip_distance_id INT PRIMARY KEY,
    trip_distance FLOAT
);

CREATE TABLE rate_code_dim (
    rate_code_id INT PRIMARY KEY,
    RatecodeID INT,
    rate_code_name VARCHAR(50)
);

CREATE TABLE pickup_location_dim (
    pickup_location_id INT PRIMARY KEY,
    PULocationID INT,
    Borough VARCHAR(50),
    Zone VARCHAR(100),
    service_zone VARCHAR(50)
);

CREATE TABLE dropoff_location_dim (
    dropoff_location_id INT PRIMARY KEY,
    DOLocationID INT,
    Borough VARCHAR(50),
    Zone VARCHAR(100),
    service_zone VARCHAR(50)
);

CREATE TABLE payment_type_dim (
    payment_type_id INT PRIMARY KEY,
    payment_type INT,
    payment_type_name VARCHAR(50)
);

CREATE TABLE fact_trips (
    trip_id INT PRIMARY KEY,
    VendorID INT,
    datetime_id INT,
    passenger_count_id INT,
    trip_distance_id INT,
    rate_code_id INT,
    store_and_fwd_flag CHAR(1),
    pickup_location_id INT,
    dropoff_location_id INT,
    payment_type_id INT,
    fare_amount FLOAT,
    extra FLOAT,
    mta_tax FLOAT,
    tip_amount FLOAT,
    tolls_amount FLOAT,
    improvement_surcharge FLOAT,
    total_amount FLOAT
);

BULK INSERT rate_code_dim
FROM 'C:\sql_data\rate_code_dim.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

select * from trip_distance_dim

--Total Revenue
SELECT Round(SUM(total_amount),2) AS total_revenue
FROM fact_trips;

-- Record Count
SELECT COUNT(*) AS total_trips
FROM fact_trips;

-- Average Trip Distace
SELECT ROUND(AVG(td.trip_distance), 2) AS avg_trip_distance
FROM fact_trips f
JOIN trip_distance_dim td
ON f.trip_distance_id = td.trip_distance_id;


-- Average Fare Amount
SELECT Round(AVG(fare_amount),2) AS avg_fare_amount
FROM fact_trips;

-- Average Trip Amount
SELECT Round(AVG(total_amount),2) AS avg_trip_amount
FROM fact_trips;













