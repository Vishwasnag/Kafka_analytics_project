# Kafka Databricks Lakehouse Pipeline

## Overview

This project demonstrates an end-to-end Medallion Architecture pipeline using:

* Kafka
* Databricks
* Delta Lake
* Unity Catalog
* PySpark
* SCD Type 2

The pipeline ingests Kafka records stored as CSV files and processes them through Bronze, Silver, and Gold layers inside Databricks.

---

# Architecture

```text
Kafka Producer
      ↓
Kafka Topic
      ↓
Consumer
      ↓
CSV Event Store
      ↓
Databricks Volume
      ↓
Bronze Layer
      ↓
Silver Layer
      ↓
SCD Type 2 Dimension
      ↓
Gold Analytics Tables
```

---

# Technologies Used

* Apache Kafka
* Databricks
* Delta Lake
* Unity Catalog
* PySpark
* SQL
* GitHub

---

# Medallion Architecture

## Bronze Layer

Raw ingestion layer.

Table:

```text
kafka_analytics.bronze.orders
```

Features:

* Raw CSV ingestion
* Metadata columns
* Delta format storage

---

## Silver Layer

Cleaned and transformed layer.

Table:

```text
kafka_analytics.silver.orders_clean
```

Transformations:

* Remove duplicates
* Handle null values
* Type casting
* Standardized schema

---

## SCD Type 2

Historical customer tracking.

Table:

```text
kafka_analytics.silver.dim_customers
```

Features:

* Tracks customer city changes
* Maintains historical records
* Supports current and expired records

Columns:

* customer_id
* customer_name
* city
* start_date
* end_date
* is_current

---

## Gold Layer

Analytics-ready business tables.

Tables:

```text
kafka_analytics.gold.fact_orders
kafka_analytics.gold.revenue_by_city
kafka_analytics.gold.top_products
```

Features:

* Revenue aggregation
* Product analytics
* Reporting-ready datasets

---

# Project Structure

```text
kafka-databricks-lakehouse/
│
├── notebooks/
│   ├── bronze_ingestion.py
│   ├── silver_transformation.py
│   ├── scd2_customers.py
│   └── gold_aggregations.py
│
├── sql/
│   ├── optimize_tables.sql
│   └── analytics_queries.sql
│
├── sample_data/
│   └── orders.csv
│
├── architecture/
│   └── architecture.png
│
├── README.md
│
└── requirements.txt
```

---

# Delta Optimization

Optimization queries used:

```sql
OPTIMIZE kafka_analytics.gold.fact_orders;

OPTIMIZE kafka_analytics.gold.fact_orders
ZORDER BY (customer_name);
```

---

# Sample Analytics Queries

## Revenue by City

```sql
SELECT
    city,
    SUM(amount) AS total_revenue
FROM kafka_analytics.gold.fact_orders
GROUP BY city
ORDER BY total_revenue DESC;
```

---

## Top Products

```sql
SELECT
    product,
    COUNT(*) AS total_orders,
    SUM(amount) AS revenue
FROM kafka_analytics.gold.fact_orders
GROUP BY product
ORDER BY revenue DESC;
```

---

## Top Customers

```sql
SELECT
    customer_name,
    SUM(amount) AS total_spend
FROM kafka_analytics.gold.fact_orders
GROUP BY customer_name
ORDER BY total_spend DESC;
```

---

# How to Run

## Step 1

Upload CSV files into Unity Catalog Volume:

```text
/Volumes/kafka_analytics/bronze/raw_files/
```

---

## Step 2

Run notebooks in order:

1. bronze_ingestion.py
2. silver_transformation.py
3. scd2_customers.py
4. gold_aggregations.py

---

# Future Improvements

* Auto Loader
* Delta Live Tables
* Streaming ingestion from Kafka
* Workflow automation
* Data quality checks
* Change Data Feed (CDF)

---

