# AMR dbt starter

A small dbt project that turns your 1,000 AMR calls into tested response time tables. It uses the same data as your dashboard, AWS pipeline, ML prediction, and AI assistant, Jan to Jun 2026.

## What is inside

- seeds/ambulance_response_times.csv, your 1,000 calls, loaded with dbt seed
- models/staging/stg_calls.sql, cleans the raw calls, renames the columns, and builds the on time flag (1 for on time, 0 for not)
- models/marts/fct_response_by_city.sql, on time rate and average response by city
- models/marts/fct_response_by_priority.sql, on time rate and average response by priority
- models/schema.yml, the tests: call ID is unique and never empty, response time is never empty, on time flag is only 0 or 1
- profiles.yml, points dbt at DuckDB, a local database file on your own laptop, no account and no sign up
- dbt_project.yml, the project settings

## Setup, about 90 minutes for a first run

You need Python 3.9 or newer and pip. On your Mac, open Terminal and run these from inside this folder.

1. Make a virtual environment and turn it on:

   python3 -m venv .venv
   source .venv/bin/activate

2. Install dbt with DuckDB:

   pip install dbt-duckdb

3. Check the connection:

   dbt debug --profiles-dir .

4. Load the seed data:

   dbt seed --profiles-dir .

5. Build the models:

   dbt run --profiles-dir .

6. Run the tests:

   dbt test --profiles-dir .

7. Optional, see the docs site:

   dbt docs generate --profiles-dir .
   dbt docs serve --profiles-dir .

The commands use --profiles-dir . because profiles.yml sits in this folder for the starter. If you move it to ~/.dbt later, you can drop that flag.

## Numbers to check

After dbt run, open dev.duckdb and check the two fact tables against these numbers from your AWS pipeline:

- Overall: 719 on time calls out of 1,000, 71.9 percent, average response 12.53 minutes
- By city: Frisco highest at 77.14 percent, Arlington lowest at 67.82 percent
- By priority: P1 11.82 minutes, P2 12.14 minutes, P3 14.12 minutes

If the numbers match, the models are right. If a test fails, dbt test will tell you which one and why.

## Resume line

Built dbt models in SQL to transform 1,000 AMR calls into tested response time tables, on time rate by city and average response by priority, using dbt Core with DuckDB.

## GitHub

This folder is not on GitHub yet. When you are happy with it, add it to a repo, the same way your other projects went up. Nothing here needs a paid account.

## Next steps, if you want them later

- Load the same models into Snowflake with a 30 day trial, the models do not change, only the profile does
- Add a model for on time rate by unit, or by hour of day
- Add dbt docs descriptions for each column
