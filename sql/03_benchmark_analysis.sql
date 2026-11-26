-- Script 03: National & State Readmission Rate Analysis (Per 1,000 Discharges)

-- Query 1: National Readmission Benchmark by Clinical Condition

SELECT 
	condition_name,
	COUNT(*) AS reporting_hospitals,
	SUM(discharges) AS total_discharges,
	SUM(readmissions) AS total_readmissions,
	ROUND((SUM(readmissions)::NUMERIC / SUM(discharges)::NUMERIC) * 1000, 2) AS weighted_rate_per_1000,
	ROUND(AVG(excess_readmission_ratio), 4) AS avg_excess_ratio
FROM clean_hrrp_readmissions
WHERE discharges IS NOT NULL
AND readmissions IS NOT NULL
GROUP BY condition_name
ORDER BY weighted_rate_per_1000 DESC; 

-- Query 2: State-by-State Readmission Benchmark (Per 1,000 Discharges)

SELECT 
	state,
	COUNT(DISTINCT facility_id) AS reporting_hospitals,
	SUM(discharges) AS total_discharges,
	SUM(readmissions) AS total_readmissions,
	ROUND((SUM(readmissions)::NUMERIC / SUM(discharges)::NUMERIC) * 1000, 2) AS weighted_rate_per_1000,
	ROUND(AVG(excess_readmission_ratio), 4) AS avg_excess_ratio
FROM clean_hrrp_readmissions
WHERE discharges IS NOT NULL
	AND readmissions IS NOT NULL
GROUP BY state
ORDER BY weighted_rate_per_1000 DESC;
	