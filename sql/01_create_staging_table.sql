-- Script 01: Create Bronze Staging Table for CMS Hospital Readmissions (HRRP FY 2026)
-- Source: data.cms.gov | Performance Period: 07/01/2021 - 06/30/2024
-- Note: All columns loaded as TEXT first so 'N/A' and 'Too Few to Report' import cleanly before Silver/Gold casting


CREATE TABLE raw_hrrp_readmissions (
facility_name TEXT,
facility_id TEXT,
state TEXT,
measure_name TEXT,
number_of_discharges TEXT,
footnote TEXT,
excess_readmission_ratio TEXT,
predicted_readmission_rate TEXT,
expected_readmission_rate TEXT,
number_of_readmissions TEXT,
start_date TEXT,
end_date TEXT
);