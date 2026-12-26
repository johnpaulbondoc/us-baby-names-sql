-- Exploratory Data Analysis

-- Counts the rows and check if there are NULL values
SELECT
	COUNT(*) overall_row_count,
	COUNT(state) state_row_count,
	COUNT(gender) gender_row_count,
	COUNT(year) year_row_count,
	COUNT(name) name_row_count,
	COUNT(births) birth_row_count
FROM baby_names; -- 2, 212, 361

-- Checking for duplicates in the table
SELECT
	state birth_state,
	name baby_name,
	gender baby_gender,
	year birth_year,
	COUNT(*) baby_total_row_count
FROM baby_names
GROUP BY birth_state, baby_name, baby_gender, birth_year
HAVING COUNT(*) > 1;

-- Retrieves the first 5 rows from the table
SELECT
	*
FROM baby_names
LIMIT 5;

-- REGIONS

-- Counts the rows and check if there are NULL values
SELECT
	COUNT(*),
	COUNT(state) state_row_count,
	COUNT(region) region_row_count
FROM regions;

-- Checking for duplicates
SELECT
	state,
	region,
	COUNT(*) region_total_row_count
FROM regions
GROUP BY state, region
HAVING COUNT(*) > 2;