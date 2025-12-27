# 🚕 NYC Taxi Data Warehouse & Analytics Dashboard

## Project Overview

This project demonstrates a **full end-to-end data engineering and analytics workflow** using **NYC Taxi Trip Data**.
It is built to practice real-world **ETL, data warehousing, SQL analytics, and dashboarding** skills for data engineering or analyst internships.

The project includes:

* Data extraction & transformation
* Star Schema design in SQL Server
* Interactive analytics dashboard using Streamlit & Plotly

---

## Folder Structure

```
project-root/
│
├── .venv/             # Python virtual environment
├── file/              # Raw & transformed CSV data files
├── images/            # Project diagrams & dashboard screenshots
├── src/               # Source code (ETL scripts + Streamlit dashboard)
```

---

## 🌐 Data Source

* NYC Taxi Trip Records (Yellow Taxi)
* Format: CSV / Parquet
* Source: [NYC TLC Trip Record Data](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)

**Data includes:**

* Pickup & dropoff datetime
* Passenger count, trip distance, fare, payment type
* Pickup & dropoff locations (mapped to NYC boroughs/zones)

---

## 🛠 Project Architecture

### 1. Data Extraction & Transformation (ETL)

* Loaded raw CSV files using **pandas**
* Converted datetime columns to `datetime` type
* Removed duplicates and invalid rows
* Created derived columns:

  * Hour, day, month, year, weekday for pickup & dropoff
* Mapped categorical codes (RatecodeID, payment_type) to descriptive names
* Merged location info from `taxi_zone_lookup.csv`

### 2. Data Warehouse: Star Schema

**Fact Table:**

* `fact_trips`: contains trip-level metrics + references to dimension tables

**Dimension Tables:**

1. `datetime_dim` — Pickup & dropoff date-time breakdown
2. `passenger_count_dim` — Passenger count info
3. `trip_distance_dim` — Trip distances
4. `rate_code_dim` — Rate code descriptions
5. `pickup_location_dim` — Pickup zone info (borough, service zone)
6. `dropoff_location_dim` — Dropoff zone info
7. `payment_type_dim` — Payment type descriptions

**Star Schema Diagram:**
![Star Schema](images\starschema.png)

**Project Architecture Diagram:**
![Architecture](images\projectArch.png)

---

## 3. Analytics & SQL Queries

**Key Metrics / KPIs calculated using SQL queries:**

* Total Revenue
* Total Trips
* Average Trip Distance
* Average Fare Amount
* Average Trip Amount

**Dimension-based aggregations:**

* Trips by hour of day
* Revenue by pickup borough
* Trips by payment type

---

## 4. Streamlit Dashboard

**Dashboard Features:**

* Clean, professional layout with **KPI cards**
* **Interactive charts** using Plotly:

  * Hourly trips (Bar chart)
  * Revenue by borough (Pie chart)
  * Payment type distribution (Bar chart)
* Fully responsive & interactive
* Portfolio-ready visualization for remote internship showcase

**Sample Dashboard Screenshot:**
![Dashboard](images\dashboard.png)

---

## 5. Tech Stack

* **Python 3.13** – ETL, dashboard scripting
* **pandas** – Data transformation & cleaning
* **pyodbc** – SQL Server connection
* **SQL Server** – Data warehouse (star schema)
* **Streamlit** – Interactive dashboard frontend
* **Plotly** – Charts & visualizations

---

## 6. Setup & Run Instructions

### 1️⃣ Clone repository

```bash
git clone <your-repo-url>
cd project-root
```

### 2️⃣ Activate virtual environment

```bash
# Windows
.\.venv\Scripts\activate
```

### 3️⃣ Install dependencies

```bash
python -m pip install -r requirements.txt
```

### 4️⃣ Configure SQL Server

* Create database: `nyc_taxi_dw`
* Create tables: `fact_trips`, dimension tables
* Load CSV files into corresponding tables using SQL Server import or `BULK INSERT`

### 5️⃣ Run Streamlit Dashboard

```bash
python -m streamlit run src/dashboard.py
```

* Open browser at [http://localhost:8501](http://localhost:8501)

---

## 7. Learning Outcomes

* Full **ETL workflow** from raw CSV → cleaned data → data warehouse
* **Star Schema design** implementation in SQL Server
* **SQL joins & aggregations** for analytical queries
* **Interactive dashboarding** for business insights
* Practical experience in **data engineering + analytics + visualization**

---
