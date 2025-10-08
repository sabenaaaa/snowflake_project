-- Top 5 categories by revenue
SELECT PRODUCT_CATEGORY, total_revenue
FROM retail_analytics.public.product_category_revenue
ORDER BY total_revenue DESC
LIMIT 5;

-- Revenue split by gender
SELECT * FROM retail_analytics.public.gender_revenue;

-- Revenue by age group
SELECT * FROM retail_analytics.public.age_group_revenue;

-- Top 10 high-value customers
SELECT
  CUSTOMER,
  SUM(TOTAL_AMOUNT) AS total_spent,
  COUNT(*) AS total_transactions,
  ROUND(SUM(TOTAL_AMOUNT) / COUNT(*), 2) AS avg_spent_per_transaction
FROM retail_analytics.public.sales_data
GROUP BY CUSTOMER
ORDER BY total_spent DESC
LIMIT 10;

-- Average quantity per transaction by category
SELECT
  PRODUCT_CATEGORY,
  ROUND(AVG(QUANTITY), 2) AS avg_quantity_per_transaction
FROM retail_analytics.public.sales_data
GROUP BY PRODUCT_CATEGORY
ORDER BY avg_quantity_per_transaction DESC;
