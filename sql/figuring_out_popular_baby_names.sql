-- In this file, we'll figure out what baby name is the most popular

-- To see statistical information about the numbers in the table
SELECT
	MIN(year) oldest_year, -- 1980
	MIN(births) lowest_no_birth, -- 5
	MAX(year) latest_year, -- 2009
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

-- Outlier or bluckbuster name?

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
		RANK() OVER (PARTITION BY gender ORDER BY SUM(births) DESC) rank_num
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