-- Popular Names by Region

SELECT
	bn.name baby_name,
	COUNT(bn.name) name_count,
	r.state,
	r.region
FROM regions r
INNER JOIN baby_names bn
	ON r.state = bn.state
GROUP BY baby_name, r.state, region
ORDER BY name_count DESC;