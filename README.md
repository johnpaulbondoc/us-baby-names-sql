# U.S. Baby Names Analysis (1980–2009) — SQL

An exploratory and analytical SQL project examining U.S. baby name trends across **2,212,361 records** from **1980 to 2009**, joined with a U.S. state-to-region mapping table.

## Project Goals
- Set up a normalized two-table relational schema (`regions` and `baby_names`) with primary and foreign key constraints.
- Perform exploratory data analysis (row counts, `NULL` checks, and duplicate checks) before querying trends.
- Analyze name popularity, distribution skewness, year-over-year changes, gender growth, and regional patterns using SQL.

## Tools & Environment
- **SQL Dialect:** PostgreSQL syntax (`::VARCHAR`, `PERCENTILE_DISC`, `STDDEV`, `NULLIF`)
- **Database Client:** DBeaver (used for table creation and CSV data import)

## Database Schema
- **`regions`** — Reference table mapping each 2-letter `State` code (`PRIMARY KEY`) to its `Region`.
- **`baby_names`** — Transaction-level birth counts by `State` (`FOREIGN KEY` referencing `regions.State`), `Gender`, `Year`, `Name`, and `Births`.

## Repository Contents
1. **`tables_creation.sql`** — Creates the `regions` and `baby_names` tables and defines the foreign key relationship.
2. **`data_integ_check.sql`** — Verifies total row count (`2,212,361`), checks for `NULL` values across columns, previews sample rows, and checks for duplicate keys.
3. **`figuring_out_popular_baby_names.sql`** — Inspects summary statistics (`MIN`, `MAX`, `AVG`, `STDDEV`, and quartiles via `PERCENTILE_DISC`), top names overall, per gender, and per decade, running totals for `Jessica` and `Michael`, top-10 share of yearly births, and largest year-over-year jumps.
4. **`gender_totals.sql`** — Tracks total births per gender, year-over-year birth differences and percentage growth, and gender counts by state and region.
5. **`names_by_region.sql`** — Ranks top 3 names per region, summarizes total births by region and state, and identifies the top contributing states for the #1 male and female names (`Michael` and `Jessica`).

## Key Findings Observed
- **Span & Scale:** The dataset covers **1980–2009** across **2,212,361 rows**.
- **Right-Skewed Birth Counts:** The minimum birth count per record is **5**, the 25th percentile is **7**, the median is **11**, and the 75th percentile is **29**, while the average is **44.62** and the maximum reaches **8,240**—showing that a small number of very popular names pull the average upward.
- **Top Overall Names:** `Michael` and `Jessica` are the #1 names examined across 1980–2009, with additional breakdowns of which states and regions contributed most to their totals.

## SQL Skills Demonstrated
- **DDL & Keys:** `CREATE TABLE`, `PRIMARY KEY`, and `FOREIGN KEY` constraints
- **Data Quality Checks:** `COUNT(*)` vs. `COUNT(column)`, `GROUP BY` + `HAVING` duplicate checks
- **Aggregations & Statistics:** `SUM`, `AVG`, `MIN`, `MAX`, `STDDEV`, `PERCENTILE_DISC`
- **Joins & Subqueries:** `INNER JOIN` / `JOIN` across `baby_names` and `regions`, scalar subquery for max-value lookup
- **CTEs & Window Functions:** Multi-step `WITH` CTEs, `RANK()`, `ROW_NUMBER()`, `LAG()`, and running `SUM(...) OVER (...)`
- **Safe Math & Formatting:** `NULLIF()` to prevent divide-by-zero errors, `ROUND()`, `FLOOR()`, `CONCAT()`, and type casting (`::VARCHAR`)
