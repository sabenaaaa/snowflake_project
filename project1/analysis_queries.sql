-- 3️⃣ analysis_queries.sql
-- Summary counts
SELECT 'recipes' AS table_name, COUNT(*) AS total_records FROM recipes
UNION ALL
SELECT 'recipe_ingredients', COUNT(*) FROM recipe_ingredients
UNION ALL
SELECT 'recipe_instructions', COUNT(*) FROM recipe_instructions
UNION ALL
SELECT 'recipe_nutrients', COUNT(*) FROM recipe_nutrients;

-- Cuisine stats
SELECT cuisine, COUNT(*) AS total_recipes
FROM recipes
GROUP BY cuisine
ORDER BY total_recipes DESC
LIMIT 10;

-- Average rating per cuisine
SELECT cuisine, ROUND(AVG(rating), 2) AS avg_rating, COUNT(*) AS total_recipes
FROM recipes
WHERE rating IS NOT NULL
GROUP BY cuisine
HAVING COUNT(*) > 5
ORDER BY avg_rating DESC
LIMIT 10;

-- Time analysis
SELECT cuisine, ROUND(AVG(prep_time_min), 1) AS avg_prep_time,
       ROUND(AVG(cook_time_min), 1) AS avg_cook_time,
       ROUND(AVG(total_time_min), 1) AS avg_total_time
FROM recipes
GROUP BY cuisine
ORDER BY avg_total_time ASC
LIMIT 10;
