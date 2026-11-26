-- Script 02: Data Cleaning & Standardized Per-1,000 Discharge Rate Views (Silver/Gold Layer)

-- Step 1: Verify raw Bronze staging row count after CSV import

SELECT COUNT(*) AS total_raw_rows FROM raw_hrrp_readmissions;
	
	-- Step 2: Build clean Silver/Gold analytical view 
	
	CREATE VIEW clean_hrrp_readmissions AS
	SELECT
		TRIM(facility_name) AS facility_name,
		LPAD(TRIM(facility_id), 6, '0') AS facility_id,
		UPPER(TRIM(state)) AS state,
	
	 -- Step 3 : Translate raw CMS measure codes into plain-English condition names
	
	CASE TRIM(measure_name)
	 	WHEN 'READM-30-AMI-HRRP' THEN 'Heart Attack (AMI)'
		WHEN 'READM-30-CABG-HRRP' THEN 'Heart Bypass Surgery (CABG)'
		WHEN 'READM-30-COPD-HRRP' THEN 'COPD (Lung Disease)'
		WHEN 'READM-30-HF-HRRP' THEN 'Heart Failure (HF)'
		WHEN 'READM-30-HIP-KNEE-HRRP' THEN 'Hip/Knee Replacement'
		WHEN 'READM-30-PN-HRRP' THEN 'Pneumonia (PN)'
		ELSE TRIM(measure_name)
	END AS condition_name,
	
	-- Step 4: Convert numeric text columns to numbers (turning 'N/A' or 'Too Few to Report' into NULL)
	
	CASE 
		WHEN number_of_discharges IN ('N/A', 'Too Few to Report') THEN NULL
		ELSE number_of_discharges::INTEGER
	END AS discharges,
	
	CASE 
		WHEN number_of_readmissions IN ('N/A', 'Too Few to Report') THEN NULL
		ELSE number_of_readmissions::INTEGER
	END AS readmissions,
	
	CASE 
		WHEN excess_readmission_ratio IN ('N/A', 'Too Few to Report') THEN NULL
		ELSE excess_readmission_ratio::NUMERIC(6,4)
	END AS excess_readmission_ratio,
	
	CASE 
		WHEN predicted_readmission_rate IN ('N/A', 'Too Few to Report') THEN NULL
		ELSE predicted_readmission_rate::NUMERIC(6,4)
	END AS predicted_rate_pct,
	
	CASE 
		WHEN expected_readmission_rate IN ('N/A', 'Too Few to Report') THEN NULL
		ELSE expected_readmission_rate::NUMERIC(6,4)
	END AS expected_rate_pct,
	
	-- Step 5: Core Healthcare KPI (Readmissions per 1,000 Discharges) & Date Formatting
	
	CASE
		WHEN number_of_discharges IN ('N/A', 'Too Few to Report')
			OR number_of_readmissions IN ('N/A', 'Too Few to Report')
			OR number_of_discharges::INTEGER = 0
		THEN NULL
		ELSE ROUND((number_of_readmissions::NUMERIC / number_of_discharges::NUMERIC) * 1000, 2)
	END AS readmissions_per_1000_discharges,

	TO_DATE(start_date, 'MM/DD/YYYY') AS period_start,
	TO_DATE(end_date, 'MM/DD/YYYY') AS period_end
FROM raw_hrrp_readmissions; 