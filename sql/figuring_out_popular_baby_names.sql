-- In this file, we'll figure out what baby name is the most popular
-- I cast the year as a varchar to remove the comma and also for display purposes

-- To see statistical information about the numbers in the table
SELECT
	MIN(year)::VARCHAR oldest_year, -- 1980
	MIN(births) lowest_no_birth, -- 5
	MAX(year)::VARCHAR latest_year, -- 2009
	MAX(births) highest_no_births, -- 8240
	AVG(births) avg_births, -- 44.62
	STDDEV(births) stddev_births
FROM baby_names;
-- Since the average is closer to the minimum value number of births, this tells us that our data is right skewed, and the maximum number of births is definitely pulling the average value

-- Splitting and figuring out the number of births per percentage
SELECT
	PERCENTILE_DISC(.25) WITHIN GROUP (ORDER BY births) one_fourth_value, -- 7
	PERCENTILE_DISC(.5) WITHIN GROUP (ORDER BY births) median_value, -- 11
	PERCENTILE_DISC(.75) WITHIN GROUP (ORDER BY births) three_fourth_value -- 29
FROM baby_names;
-- The result confirms that the maximum number is an outlier, because 75% of our data is 29 below - that is 3/4 of our data

-- Top 3 poopular names by decade
WITH decade_count AS (
	SELECT
		name baby_name,
		gender baby_gender,
		CONCAT(FLOOR(year / 10) * 10, 's') year_decade,
		SUM(births) name_count,
		RANK() OVER (
			PARTITION BY CONCAT(FLOOR(year / 10) * 10, 's'),
			gender
			ORDER BY SUM(births) DESC) rank_num
	FROM baby_names
	GROUP BY baby_name, baby_gender, year_decade
)
SELECT
	baby_name,
	baby_gender,
	year_decade,
	name_count,
	rank_num
FROM decade_count
WHERE rank_num <= 3
ORDER BY baby_gender, year_decade, name_count DESC;

-- Retrieves the top 5 popular names regardless of gender
SELECT
	name popular_name,
	SUM(births) name_birth_total
FROM baby_names
GROUP BY popular_name
ORDER BY name_birth_total DESC
LIMIT 5;

-- Retrieves the top 5 popular names per gender
WITH names_ranked AS (
	SELECT
		name popular_names,
		gender baby_gender,
		SUM(births) AS total_birth_count,
		RANK() OVER (
			PARTITION BY gender 
			ORDER BY SUM(births) DESC) rank_num
	FROM baby_names
	GROUP BY popular_names, baby_gender
)
SELECT
	rank_num,
	popular_names,
	baby_gender,
	total_birth_count
FROM names_ranked
WHERE rank_num <= 5
ORDER BY baby_gender, total_birth_count DESC;

-- Top 1 Names (Jessica and Michael) Performance from 1980 - 2009
SELECT
    name baby_name,
    SUM(births) yearly_birth,
    SUM(SUM(births)) OVER (
        PARTITION BY name
        ORDER BY year) running_births,
    year birth_year
FROM baby_names
WHERE name IN ('Jessica', 'Michael')
GROUP BY name, birth_year
ORDER BY baby_name, birth_year;

-- So, who was the outlier or the blockbuster?
SELECT
	*
FROM baby_names
WHERE births = (
	SELECT 
		MAX(births) FROM baby_names
	);

-- Share of the top 10 names per year to the total number of births of its year
WITH yearly_totals AS (
	SELECT
		year,
		SUM(births) yearly_births
	FROM baby_names
	GROUP BY year
), yearly_rank_names AS (
	SELECT
		year,
		name,
		SUM(births) name_count,
		RANK () OVER (
			PARTITION BY year
			ORDER BY SUM(births) DESC
		) year_rank
	FROM baby_names
	GROUP BY year, name
), top_10_names_yearly AS (
	SELECT
		year,
		SUM(name_count) top_10_names
	FROM yearly_rank_names
	WHERE year_rank <= 10
	GROUP BY year
)
SELECT
	t.year::VARCHAR,
	y.yearly_births,
	t.top_10_names,
	CONCAT(ROUND((t.top_10_names * 100.0) / y.yearly_births, 2), '%') top_10_names_pct
FROM top_10_names_yearly t
INNER JOIN yearly_totals y
	ON t.year = y.year
ORDER BY t.year;

-- Pick names from the lowest number of births and see how they progress
WITH yearly_births AS (
	SELECT
		name,
		year,
		SUM(births) birth_count
	FROM baby_names
	WHERE name IN ('Jonas', 'Bianca')
	GROUP BY name, year
)
SELECT
	name baby_name,
	year::VARCHAR birth_year,
	birth_count,
	LAG(birth_count) OVER (PARTITION BY name ORDER BY year) AS prev_yr_births,
    birth_count - LAG(birth_count) OVER (PARTITION BY name ORDER BY year) AS yr_over_yr_diff
FROM yearly_births;

-- Retrieves the top 10 names with the most jumps in birth count (rising names?)
WITH yearly_births AS (
    SELECT
        name,
        year,
        SUM(births) birth_count
    FROM baby_names
    GROUP BY name, year
),
changes AS (
    SELECT
        name,
        year,
        birth_count,
        LAG(birth_count) OVER (PARTITION BY name ORDER BY year) prev_yr_births,
        birth_count - LAG(birth_count) OVER (PARTITION BY name ORDER BY year) yr_diff
    FROM yearly_births
)
SELECT
    name baby_name,
    year::VARCHAR jump_year,
    prev_yr_births,
    birth_count new_births,
    yr_diff AS jump_size
FROM changes
WHERE yr_diff IS NOT NULL
ORDER BY jump_size DESC
LIMIT 10;

