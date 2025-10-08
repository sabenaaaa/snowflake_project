-- 2️⃣ transform_and_load_data.sql
CREATE OR REPLACE TABLE recipes (
  recipe_id        VARCHAR PRIMARY KEY,
  cuisine          VARCHAR,
  title            VARCHAR,
  url              VARCHAR,
  rating           FLOAT,
  total_time_min   INTEGER,
  prep_time_min    INTEGER,
  cook_time_min    INTEGER,
  description      VARCHAR,
  serves           VARCHAR,
  continent        VARCHAR,
  country_state    VARCHAR,
  loaded_at        TIMESTAMP_LTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE TABLE recipe_ingredients (
  recipe_id   VARCHAR,
  ingredient  VARCHAR,
  ord         INTEGER
);

CREATE OR REPLACE TABLE recipe_instructions (
  recipe_id   VARCHAR,
  step_num    INTEGER,
  instruction VARCHAR
);

CREATE OR REPLACE TABLE recipe_nutrients (
  recipe_id    VARCHAR,
  nutrient_key VARCHAR,
  nutrient_val VARCHAR
);

INSERT INTO recipes (... see main query ...);
INSERT INTO recipe_ingredients (... see main query ...);
INSERT INTO recipe_instructions (... see main query ...);
INSERT INTO recipe_nutrients (... see main query ...);
