# Retail Analytics SQL Project

## Overview
This project demonstrates a simple **Retail Analytics** workflow using SQL. It creates a database, loads CSV data directly into a table, and performs analytical queries to extract insights such as:
- Revenue by product category
- Gender-based and age-based revenue segmentation
- Top customers and best-selling categories

---


## Steps to Run

1. **Open your SQL environment** (e.g., Snowflake worksheet or SQL editor).  
2. **Run the setup script:**
   ```sql
   -- Run all commands from retail_analytics_setup.sql
   ```
   This will create all necessary objects and load your data directly into the table.

3. **Execute queries:**
   ```sql
   -- Run all commands from retail_analytics_queries.sql
   ```
   You’ll get insights like:
   - Top 5 product categories by revenue
   - Revenue breakdown by gender and age group
   - Top 10 customers by total spend

---

## Note
- Data should be uploaded directly into the `retail_analytics.public.sales_data` table (via UI or stage copy).

