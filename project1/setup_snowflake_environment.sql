-- 1️⃣ setup_snowflake_environment.sql
CREATE DATABASE json_db;
USE DATABASE json_db;

CREATE SCHEMA base;
CREATE SCHEMA analytics;

CREATE OR REPLACE FILE FORMAT ff_json_auto
  TYPE = 'JSON'
  ENABLE_OCTAL = FALSE
  STRIP_OUTER_ARRAY = FALSE
  NULL_IF = ('NULL', 'null');

CREATE OR REPLACE STAGE st_us_state_recipes
  FILE_FORMAT = ff_json_auto;

CREATE OR REPLACE TABLE raw_recipes_json (
  load_id     VARCHAR,
  filename    VARCHAR,
  json_doc    VARIANT,
  loaded_at   TIMESTAMP_LTZ DEFAULT CURRENT_TIMESTAMP
);

COPY INTO RAW_RECIPES_JSON (json_doc)
FROM @st_us_state_recipes/US_STATE_recipes.json
FILE_FORMAT = (TYPE = 'JSON')
ON_ERROR = 'CONTINUE';
