import pyodbc
import pandas as pd
import streamlit as st

conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=nyc_taxi_dw;"
    "Trusted_Connection=yes;"
)

st.title("NYC Taxi Dashboard")

# Total Revenue
total_revenue = pd.read_sql("SELECT SUM(total_amount) AS total_revenue FROM fact_trips", conn)
st.metric("Total Revenue", f"${total_revenue['total_revenue'][0]:,.2f}")

# Record Count
total_trips = pd.read_sql("SELECT COUNT(*) AS total_trips FROM fact_trips", conn)
st.metric("Total Trips", total_trips['total_trips'][0])

# Average Trip Distance
avg_distance = pd.read_sql("""
SELECT AVG(td.trip_distance) AS avg_trip_distance
FROM fact_trips f
JOIN trip_distance_dim td
ON f.trip_distance_id = td.trip_distance_id
""", conn)
st.metric("Average Trip Distance", f"{avg_distance['avg_trip_distance'][0]:.2f} miles")

# Average Fare Amount
avg_fare = pd.read_sql("SELECT AVG(fare_amount) AS avg_fare_amount FROM fact_trips", conn)
st.metric("Average Fare Amount", f"${avg_fare['avg_fare_amount'][0]:.2f}")

# Average Trip Amount
avg_total = pd.read_sql("SELECT AVG(total_amount) AS avg_trip_amount FROM fact_trips", conn)
st.metric("Average Trip Amount", f"${avg_total['avg_trip_amount'][0]:.2f}")
