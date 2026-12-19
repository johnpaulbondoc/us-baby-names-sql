-- Total births per gender
SELECT
	gender,
	SUM(births) gender_total
FROM baby_names
GROUP BY gender
ORDER BY gender_total DESC;

-- Birth growth per gender
WITH yearly_births AS (
    SELECT
        year,
        gender,
        SUM(births) birth_count
    FROM baby_names
    GROUP BY year, gender
),
birth_growth AS (
    SELECT
        year,
        gender,
        birth_count,
        LAG(birth_count) OVER (
            PARTITION BY gender
            ORDER BY year
        ) prev_births
    FROM yearly_births
)
SELECT
    year,
    gender,
    birth_count,
    prev_births,
    birth_count - prev_births birth_difference,
    ROUND(
        (birth_count - prev_births) * 100.0 / NULLIF(prev_births, 0),
        2
    ) growth_percentage
FROM birth_growth
ORDER BY gender, year;

-- Total gender count per state and region
SELECT
	bn.gender,
	SUM(bn.births) gender_count,
	r.state,
	r.region
FROM baby_names bn
INNER JOIN regions r 
	ON bn.state = r.state
GROUP BY bn.gender, r.state, r.region
ORDER BY region;