# CMS Hospital 30-Day Readmission & Quality Outlier Analysis

**End-to-End Healthcare Quality Pipeline (`PostgreSQL` • `Python` • `Tableau`)**

---

## Executive Summary & Business Problem
Under CMS's Hospital Readmissions Reduction Program (HRRP), hospitals face Medicare reimbursement penalties for excess 30-day readmissions across six high-volume clinical conditions. Raw readmission counts alone distort performance because large urban medical centers treat dramatically higher patient volumes than smaller community hospitals.

This project builds an end-to-end **Bronze → Silver → Gold** analytics pipeline to standardize hospital readmission performance into **volume-weighted readmissions per 1,000 discharges**, identify state-level geographic disparities, and flag statistical high-outlier facilities (`≥ 90th percentile` within each clinical condition) for targeted quality intervention.

---

## Dashboard Preview
![CMS Hospital Readmissions Executive Dashboard](tableau/dashboard_preview.png)

---

## Key Clinical & Analytical Findings
* **Primary Condition Burden:** Across **8,037 valid hospital-condition reporting pairs** (`2,477` unique reporting hospitals nationwide), **Heart Failure (`HF`)** drives the highest readmission burden at **196.86 readmissions per 1,000 discharges**, followed closely by **COPD (`191.25 per 1,000`)** and **Pneumonia (`161.88 per 1,000`)**.
* **Surgical vs. Chronic Care Contrast:** Elective orthopedic procedures (**Hip/Knee Replacement**) exhibit roughly **4x lower** readmission rates (**46.58 per 1,000 discharges**) than chronic cardiopulmonary conditions.
* **Geographic Variance:** State-level aggregation across the continental U.S. identified **West Virginia (`188.60 per 1,000`)**, **Michigan (`181.98 per 1,000`)**, and **New Jersey (`181.52 per 1,000`)** as the highest readmission-burden states nationally.
* **Statistical Outlier Flagging:** Condition-specific **90th-percentile thresholds** (`e.g., 252.73 per 1,000 for COPD; 248.31 per 1,000 for Heart Failure`) isolated **807 high-outlier hospital-condition pairs** (`top 10% worst performers`) ranked by Z-score for executive intervention.

---

## Tech Stack & Pipeline Architecture
* **PostgreSQL (`sql/`):**
  * `01_create_staging_table.sql` — Raw Bronze staging ingestion (`18,330` CMS HRRP records).
  * `02_clean_and_rate_views.sql` — Silver/Gold analytical view (`clean_hrrp_readmissions`) casting `'N/A'` / `'Too Few to Report'` text strings to `NULL`, preserving 6-digit leading-zero facility CCNs (`LPAD`), mapping cryptic measure codes to readable clinical names, and computing standardized `readmissions_per_1000_discharges`.
  * `03_benchmark_analysis.sql` — Volume-weighted national condition and state-level `GROUP BY` benchmarks.
  * `04_export_clean_data.sql` — Reproducible export of the cleaned Silver layer (`clean_hrrp_readmissions.csv`).
* **Python / Jupyter (`python/`):**
  * `01_readmission_outlier_analysis.ipynb` — `pandas` & `numpy` statistical pipeline computing condition-stratified **90th-percentile cutoffs (`p90_cutoff`)**, **Z-scores**, and **`is_high_outlier`** flags, exporting `hrrp_tableau_ready.csv`.
* **Tableau (`tableau/`):**
  * `cms_readmission_dashboard.twbx` — Interactive 4-panel executive dashboard featuring KPI scorecards (`807` outlier flags, `2,477` reporting hospitals, `168` weighted rate per 1,000), a Lower 48 U.S. state choropleth map, clinical condition benchmark bars, and a multi-condition High-Outlier Hospital Watchlist.

---

## Repository Structure
```text
healthcare_quality_portfolio/
├── data/
│   ├── FY_2025_Hospital_Readmissions_Reduction_Program_Hospital.csv
│   ├── clean_hrrp_readmissions.csv
│   └── hrrp_tableau_ready.csv
├── sql/
│   ├── 01_create_staging_table.sql
│   ├── 02_clean_and_rate_views.sql
│   ├── 03_benchmark_analysis.sql
│   └── 04_export_clean_data.sql
├── python/
│   └── 01_readmission_outlier_analysis.ipynb
├── tableau/
│   ├── cms_readmission_dashboard.twbx
│   └── dashboard_preview.png
└── README.md
```
