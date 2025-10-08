-- Create a new database & schema
CREATE OR REPLACE DATABASE retail_analytics;
CREATE OR REPLACE SCHEMA retail_analytics.public;

-- Create table matching your CSV columns
CREATE OR REPLACE TABLE retail_analytics.public.sales_data (
    CUSTOMER STRING,
    GENDER STRING,
    AGE INT,
    PRODUCT_CATEGORY STRING,
    QUANTITY INT,
    PRICE_PER_UNIT DECIMAL(10,2),
    TOTAL_AMOUNT DECIMAL(10,2)
);

-- Create a named stage
CREATE OR REPLACE STAGE retail_stage;

-- Data directly uploaded into table
-- Preview first 10 rows
SELECT * FROM retail_analytics.public.sales_data LIMIT 10;

-- Aggregation queries
CREATE OR REPLACE TABLE retail_analytics.public.product_category_revenue AS
SELECT
  PRODUCT_CATEGORY,
  SUM(TOTAL_AMOUNT) AS total_revenue,
  SUM(QUANTITY) AS total_units_sold,
  AVG(PRICE_PER_UNIT) AS avg_price_per_unit
FROM retail_analytics.public.sales_data
GROUP BY PRODUCT_CATEGORY;

CREATE OR REPLACE TABLE retail_analytics.public.gender_revenue AS
SELECT
  GENDER,
  SUM(TOTAL_AMOUNT) AS total_revenue,
  COUNT(DISTINCT CUSTOMER) AS unique_customers
FROM retail_analytics.public.sales_data
GROUP BY GENDER;

CREATE OR REPLACE TABLE retail_analytics.public.age_group_revenue AS
SELECT
  CASE 
    WHEN AGE < 25 THEN 'Under 25'
    WHEN AGE BETWEEN 25 AND 40 THEN '25-40'
    WHEN AGE BETWEEN 41 AND 60 THEN '41-60'
    ELSE '60+' END AS age_group,
  SUM(TOTAL_AMOUNT) AS total_revenue
FROM retail_analytics.public.sales_data
GROUP BY age_group;
