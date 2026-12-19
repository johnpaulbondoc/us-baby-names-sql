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

-- Births per state
SELECT
	SUM(bn.births) region_birth_count,
	r.state,
	r.region
FROM baby_names bn 
JOIN regions r
	ON bn.state = r.state
GROUP BY r.state, r.region
ORDER BY region, region_birth_count DESC;

-- State and Region with the most contribution to Michael and Jessica being number one
WITH name_totals AS (
    SELECT
        name,
        gender,
        SUM(births) total_births
    FROM baby_names
    GROUP BY name, gender
),
ranked_names AS (
    SELECT
        name,
        gender,
        total_births,
        ROW_NUMBER() OVER (
            PARTITION BY gender
            ORDER BY total_births DESC
        ) name_rank
    FROM name_totals
),
top_names AS (
    SELECT name, gender
    FROM ranked_names
    WHERE name_rank = 1
),
state_totals AS (
    SELECT
        tn.name,
        tn.gender,
        r.state,
        r.region,
        SUM(bn.births) name_count
    FROM baby_names bn
    INNER JOIN regions r
        ON bn.state = r.state
    INNER JOIN top_names tn
        ON bn.name = tn.name
        AND bn.gender = tn.gender
    GROUP BY tn.name, tn.gender, r.state, r.region
),
ranked_states AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY gender
            ORDER BY name_count DESC
        ) state_rank
    FROM state_totals
)
SELECT
    name,
    gender,
    name_count,
    state,
    region
FROM ranked_states
WHERE state_rank <= 3;