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

-- 