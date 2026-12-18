-- Popular Names by Region

-- Top 3 per Region
WITH names_rank_per_region AS (
    SELECT
        bn.name baby_name,
        SUM(bn.births) name_count,
        ROW_NUMBER() OVER (
            PARTITION BY r.region
            ORDER BY SUM(bn.births) DESC
        ) name_rank,
        r.state,
        r.region
    FROM baby_names bn
    JOIN regions r
        ON bn.state = r.state
    GROUP BY bn.name, r.state, r.region
)
SELECT
    name_rank,
    baby_name,
    name_count,
    state,
    region
FROM names_rank_per_region
WHERE name_rank <= 3
ORDER BY region, name_count DESC;

-- Births per region
SELECT
	SUM(bn.births) region_birth_count,
	region
FROM baby_names bn 
JOIN regions r
	ON bn.state = r.state
GROUP BY region
ORDER BY region_birth_count DESC;

SELECT
	SUM(bn.births) region_birth_count,
	r.state,
	r.region
FROM baby_names bn 
JOIN regions r
	ON bn.state = r.state
GROUP BY r.state, r.region
ORDER BY region, region_birth_count DESC;