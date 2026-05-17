-- ============================================
-- DELTA TABLE OPTIMIZATION QUERIES
-- File: optimize_tables.sql
-- ============================================


-- --------------------------------------------
-- 1. OPTIMIZE BRONZE TABLE
-- --------------------------------------------

OPTIMIZE kafka_analytics.bronze.orders;


-- --------------------------------------------
-- 2. OPTIMIZE SILVER TABLE
-- --------------------------------------------

OPTIMIZE kafka_analytics.silver.orders_clean;


-- --------------------------------------------
-- 3. OPTIMIZE SCD2 DIMENSION TABLE
-- --------------------------------------------

OPTIMIZE kafka_analytics.silver.dim_customers;


-- --------------------------------------------
-- 4. OPTIMIZE GOLD FACT TABLE
-- --------------------------------------------

OPTIMIZE kafka_analytics.gold.fact_orders;


-- --------------------------------------------
-- 5. OPTIMIZE GOLD AGGREGATION TABLES
-- --------------------------------------------

OPTIMIZE kafka_analytics.gold.revenue_by_city;

OPTIMIZE kafka_analytics.gold.top_products;


-- --------------------------------------------
-- 6. Z-ORDER OPTIMIZATION
-- Improves query performance
-- --------------------------------------------

OPTIMIZE kafka_analytics.gold.fact_orders
ZORDER BY (customer_name);


OPTIMIZE kafka_analytics.silver.dim_customers
ZORDER BY (customer_id);


-- --------------------------------------------
-- 7. VACUUM OLD FILES
-- Cleans unused Delta files
-- --------------------------------------------

VACUUM kafka_analytics.bronze.orders RETAIN 168 HOURS;

VACUUM kafka_analytics.silver.orders_clean RETAIN 168 HOURS;

VACUUM kafka_analytics.silver.dim_customers RETAIN 168 HOURS;

VACUUM kafka_analytics.gold.fact_orders RETAIN 168 HOURS;


