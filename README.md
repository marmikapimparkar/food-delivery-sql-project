# 🍕 Food Delivery Time Prediction — SQL Analytics Project

<p align="center">

**End-to-End SQL Data Analytics Project**

Analyzing the operational factors that influence food delivery time using PostgreSQL and advanced SQL techniques.

</p>

---

## 📌 Project Overview

Food delivery platforms operate in a highly dynamic environment where **traffic, weather, delivery distance, vehicle type, and courier experience** can directly influence delivery performance.

This project analyzes a food delivery dataset using SQL to identify the key operational factors associated with delivery time.

The project follows an end-to-end analytics workflow:

> **Raw Dataset → SQL Database → Data Validation → Exploratory Analysis → Business Analysis → Advanced SQL → BI-Ready Star Schema**

The goal is not only to query the data, but to transform raw delivery records into **actionable business insights** that could support operational and business decisions.

---

## 🎯 Business Objective

The analysis focuses on answering practical business questions such as:

* How does traffic affect delivery time?
* Which weather conditions result in longer deliveries?
* Does delivery distance influence delivery duration?
* Which vehicle types perform more efficiently?
* Does courier experience affect delivery performance?
* Which orders represent potential delivery-time outliers?
* How can delivery data be structured for BI reporting?

---

## 📊 Dataset

The project uses a **Food Delivery Time Prediction** dataset containing delivery-level records.

### Key Attributes

| Attribute                  | Description                       |
| -------------------------- | --------------------------------- |
| `order_id`                 | Unique identifier for each order  |
| `distance_km`              | Delivery distance in kilometers   |
| `weather_condition`        | Weather condition during delivery |
| `traffic_level`            | Traffic intensity during delivery |
| `vehicle_type`             | Vehicle used for the delivery     |
| `preparation_time_minutes` | Restaurant preparation time       |
| `courier_experience_years` | Courier experience                |
| `delivery_time_minutes`    | Total delivery time               |

> **Note:** The exact columns depend on the dataset version used in the repository.

---

# 🗂️ Repository Structure

```text
food-delivery-sql-project/
│
├── data/
│   └── food-delivery-time-prediction.csv
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_data_validation.sql
│   ├── 03_analysis_queries.sql
│   ├── 04_advanced_queries.sql
│   └── 05_star_schema.sql
│
└── README.md
```

---

# 🔄 Project Workflow

```text
                    ┌─────────────────────┐
                    │   Food Delivery CSV │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │   Create SQL Table  │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │   Data Validation   │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │ Exploratory Analysis│
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │ Business Analysis   │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │ Advanced SQL       │
                    └──────────┬──────────┘
                               │
                               ▼
                    ┌─────────────────────┐
                    │   Star Schema       │
                    └─────────────────────┘
```

---

# 🧰 Tech Stack

### Database

* PostgreSQL
* SQL

### SQL Skills

* Data Definition Language
* Data Manipulation Language
* Filtering and sorting
* Aggregations
* `GROUP BY`
* `HAVING`
* `CASE WHEN`
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions
* Ranking
* Data validation
* Outlier analysis
* Data modeling
* Star schema design

### Potential BI Integration

* Power BI
* Tableau

---

# 📁 SQL Analysis Modules

## 01 — Database & Table Creation

**File:** `01_create_tables.sql`

Creates the SQL table required to store the food delivery dataset.

The script focuses on:

* Table structure
* Appropriate data types
* Primary key definition
* Delivery-related attributes

Example:

```sql
CREATE TABLE delivery_orders (
    order_id INT PRIMARY KEY,
    distance_km NUMERIC(10,2),
    weather_condition VARCHAR(50),
    traffic_level VARCHAR(30),
    vehicle_type VARCHAR(50),
    preparation_time_minutes INT,
    courier_experience_years NUMERIC(5,2),
    delivery_time_minutes INT
);
```

---

## 02 — Data Validation

**File:** `02_data_validation.sql`

Before performing analysis, the dataset is checked for potential data-quality issues.

Validation includes:

* Total record count
* Duplicate records
* Missing values
* Invalid numerical values
* Unique order IDs
* Data consistency

Example:

```sql
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders
FROM delivery_orders;
```

---

## 03 — Business Analysis

**File:** `03_analysis_queries.sql`

This module focuses on answering business questions using SQL.

### Analysis Areas

**🚦 Traffic Analysis**

Compare average delivery times across traffic levels.

**🌦️ Weather Analysis**

Identify weather conditions associated with longer delivery durations.

**📏 Distance Analysis**

Analyze delivery performance across different distance ranges.

**🛵 Vehicle Analysis**

Compare delivery performance across vehicle types.

**👨‍💼 Courier Analysis**

Evaluate the relationship between courier experience and delivery time.

Example:

```sql
SELECT
    traffic_level,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_minutes), 2) AS avg_delivery_time
FROM delivery_orders
GROUP BY traffic_level
ORDER BY avg_delivery_time DESC;
```

---

# 04 — Advanced SQL Analysis

**File:** `04_advanced_queries.sql`

The advanced analysis goes beyond basic aggregation and demonstrates practical SQL techniques used in analytics.

### Techniques

* CTEs
* Window Functions
* Ranking
* Segmentation
* Multi-factor analysis
* Outlier identification
* Performance comparisons

Example:

```sql
WITH delivery_summary AS (
    SELECT
        vehicle_type,
        COUNT(*) AS total_orders,
        AVG(delivery_time_minutes) AS avg_delivery_time
    FROM delivery_orders
    GROUP BY vehicle_type
)
SELECT *
FROM delivery_summary
ORDER BY avg_delivery_time;
```

### Ranking Example

```sql
SELECT
    vehicle_type,
    ROUND(AVG(delivery_time_minutes), 2) AS avg_delivery_time,
    RANK() OVER (
        ORDER BY AVG(delivery_time_minutes)
    ) AS performance_rank
FROM delivery_orders
GROUP BY vehicle_type;
```

---

# 05 — Star Schema

**File:** `05_star_schema.sql`

The project also demonstrates how the operational delivery data can be transformed into a **BI-friendly dimensional model**.

### Proposed Architecture

```text
                         ┌──────────────────┐
                         │   dim_weather    │
                         ├──────────────────┤
                         │ weather_id       │
                         │ weather_condition│
                         └────────┬─────────┘
                                  │
                                  │
┌──────────────────┐      ┌──────▼───────────┐      ┌──────────────────┐
│   dim_vehicle    │      │   fact_delivery  │      │   dim_courier    │
├──────────────────┤      ├──────────────────┤      ├──────────────────┤
│ vehicle_id       │─────▶│ order_id         │◀─────│ courier_id       │
│ vehicle_type     │      │ distance_km      │      │ experience_years │
└──────────────────┘      │ delivery_time    │      └──────────────────┘
                          │ preparation_time │
                          │ vehicle_id       │
                          │ weather_id       │
                          │ courier_id       │
                          └────────┬─────────┘
                                   │
                          ┌────────▼─────────┐
                          │     dim_date     │
                          ├──────────────────┤
                          │ date_id          │
                          │ date             │
                          │ month            │
                          │ quarter          │
                          │ year             │
                          └──────────────────┘
```

### Fact Table

**`fact_delivery`**

Contains measurable delivery events such as:

* Delivery time
* Distance
* Preparation time
* Order information
* Dimension keys

### Dimension Tables

**`dim_weather`**

Stores weather-related attributes.

**`dim_vehicle`**

Stores vehicle information.

**`dim_courier`**

Stores courier-related attributes.

**`dim_date`**

Provides a reusable date dimension for BI reporting.

---

# 🔍 Key Business Analysis

The project investigates several operational relationships.

### 🚦 Traffic vs Delivery Time

Determine whether high traffic conditions are associated with longer delivery times.

### 🌧️ Weather vs Delivery Time

Compare average delivery performance under different weather conditions.

### 📏 Distance vs Delivery Time

Segment orders into distance ranges to understand how delivery duration changes as distance increases.

### 🛵 Vehicle Performance

Compare vehicles based on order volume, average distance, and average delivery time.

### 👨‍💼 Courier Experience

Compare delivery performance across different courier experience levels.

### ⚠️ Outlier Deliveries

Identify unusually long deliveries that may require operational investigation.

Example:

```sql
SELECT
    order_id,
    distance_km,
    delivery_time_minutes,
    vehicle_type,
    weather_condition,
    traffic_level
FROM delivery_orders
WHERE delivery_time_minutes > 120
ORDER BY delivery_time_minutes DESC;
```

---

# 📈 Potential KPIs

The SQL analysis can support a future operational dashboard containing:

| KPI                      | Purpose                         |
| ------------------------ | ------------------------------- |
| Total Orders             | Measure overall delivery volume |
| Average Delivery Time    | Monitor delivery efficiency     |
| Average Distance         | Understand delivery radius      |
| Maximum Delivery Time    | Identify extreme delays         |
| Average Preparation Time | Monitor restaurant preparation  |
| Orders by Vehicle        | Understand fleet usage          |
| Orders by Traffic Level  | Monitor operating conditions    |
| Delivery Time by Weather | Measure environmental impact    |

---

# 💡 Business Value

The analysis can help a food delivery business:

### 1. Improve Delivery-Time Estimation

Historical delivery patterns can be used to improve expected delivery times.

### 2. Optimize Courier Allocation

Courier experience and vehicle performance can be considered when assigning deliveries.

### 3. Plan for High-Traffic Periods

Traffic-based analysis can support better staffing and route planning.

### 4. Account for Weather Conditions

Adverse weather can be incorporated into operational planning.

### 5. Identify Operational Bottlenecks

Outlier deliveries can reveal unusual delays that are hidden by average metrics.

---

# 🚀 Future Improvements

The project can be extended into a complete analytics solution by adding:

* 📊 Power BI operational dashboard
* 🤖 Machine-learning delivery-time prediction
* 📍 Geographic delivery analysis
* 📅 Time-based delivery trends
* 🏪 Restaurant performance analysis
* 🚴 Courier performance dashboard
* 🔄 Automated ETL pipeline
* 📈 Predictive delivery-time modeling
* ☁️ Cloud database deployment

---


# 🧠 Skills Demonstrated

### SQL & Database

`PostgreSQL` · `SQL` · `CTEs` · `Window Functions` · `Aggregations` · `Subqueries`

### Data Analytics

`Exploratory Analysis` · `Business Analysis` · `KPI Analysis` · `Outlier Detection`

### Data Modeling

`Star Schema` · `Fact Tables` · `Dimension Tables` · `BI Data Modeling`

### Business Skills

`Problem Solving` · `Root Cause Analysis` · `Business Insights` · `Decision Support`

---

# 📌 Project Highlights

This project demonstrates an end-to-end approach to SQL analytics:

```text
Raw Data
   ↓
Database Design
   ↓
Data Validation
   ↓
Exploratory Analysis
   ↓
Business Questions
   ↓
Advanced SQL
   ↓
Data Modeling
   ↓
Business Insights
```

Rather than focusing only on writing SQL queries, the project demonstrates how SQL can be used as part of a **complete data analytics workflow**.

---

# 👩‍💻 Author

## Marmika Pimparkar

**Data Analyst | Business Analyst | SQL & Power BI**

### Technical Skills

`SQL` `PostgreSQL` `Excel` `Power BI` `Python` `Data Analytics` `Business Intelligence`

---

## ⭐ Support

If you found this project useful or interesting, consider giving the repository a ⭐ on GitHub.

---

**Built with SQL, PostgreSQL, and a business-first approach to data analytics.**
