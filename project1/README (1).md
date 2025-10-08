

This project demonstrates how to load, transform, and analyze JSON recipe data using Snowflake SQL.  
It covers how to work with **stages, **file formats**, **JSON parsing**, and **analytical queries** in Snowflake.


## ⚙️ Prerequisites

Before starting, make sure you have:
- A **Snowflake account** (free trial works).
- Access to **Snowsight** or **SnowSQL CLI**.
- A JSON file(US_STATE_recipes.json).

---

## 🚀 Step-by-Step Setup

### **1️⃣ Run Environment Setup Script**

Execute `setup_snowflake_environment.sql` in Snowflake.  
This will:
- Create a new database: `json_db`
- Create two schemas: `base` and `analytics`
- Define a JSON file format
- Create a stage named `st_us_state_recipes`

---

### **2️⃣ Upload JSON File to Stage**

Upload json file (`US_STATE_recipes.json`) into the created stage.

#### ✅ **Option 1: Using Snowflake Web UI (Snowsight)**
1. Go to your Snowflake **Database → Stages → st_us_state_recipes**
2. Click **Upload**
3. Select your `US_STATE_recipes.json` file
4. Click **Upload**

#### 💻 **Option 2: Using SnowSQL CLI**
```bash
PUT file:///path/to/US_STATE_recipes.json @json_db.base.st_us_state_recipes AUTO_COMPRESS=FALSE;
```

Verify upload:
```sql
LIST @st_us_state_recipes;
```
---

### **3️⃣ Load and Transform Data**

Run `transform_and_load_data.sql`.  
This script will:
- Create the staging table `raw_recipes_json`
- Copy JSON data from the stage into Snowflake
- Extract and flatten the JSON into structured tables:
  - `recipes`
  - `recipe_ingredients`
  - `recipe_instructions`
  - `recipe_nutrients`

Each record will be assigned a unique `recipe_id` generated using MD5.

---

### **4️⃣ Run Analytical Queries**

Now run `analysis_queries.sql` to get key insights such as:
- Total records in each table
- Top 10 cuisines by recipe count
- Top-rated cuisines
- Average prep, cook, and total times by cuisine
- Most frequently used ingredients
- Recipes with the highest calories

---

### **5️⃣ Verify the Results**

Check the data:
```sql
SELECT COUNT(*) FROM recipes;
SELECT DISTINCT cuisine FROM recipes;
SELECT * FROM recipe_ingredients LIMIT 10;
```

---


## 🧹 Optional Cleanup

To delete all created objects after testing:
```sql
DROP DATABASE json_db;
```


