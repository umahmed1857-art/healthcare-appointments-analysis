# Healthcare Appointments Analysis

## 1. Project Overview

This project analyzes 800 hospital appointments (January–June 2026) to understand completed, cancelled, and no-show rates, department cancellation patterns, and wait times. The goal is to find out where appointments are missed most, which departments keep patients waiting longest, and what can be done to reduce missed appointments and waiting time.

## 2. Dataset Summary

- Rows: 800
- Columns: 10
- Key Features:
  - Appointment details (Appointment_ID, Appointment_Date, Patient_ID, Age, Gender)
  - Department (Cardiology, Dermatology, Neurology, Orthopedics, Pediatrics)
  - Appointment_Type (Check-up, Consultation, Emergency, Follow-up)
  - Status (Completed / Cancelled / No-show)
  - Operations (Wait_Time_Minutes, Duration_Minutes)
- Missing Data: 15 values in the Age column — filled with the median age (46). After cleaning, there are zero missing values in every column.

## 3. Exploratory Data Analysis using Python

We began with data preparation and exploration in Python:

- **Data Loading:** Imported the dataset using pandas.
- **Initial Exploration:** Used `df.head()`, `df.shape`, and `df.isnull().sum()` to check the structure and missing values.
- **Findings:**
  - 800 appointments in total, 10 columns, zero missing values after cleaning.
  - Overall average wait: **41.54 minutes** (minimum 5, maximum 90).
  - Appointments by department: Neurology 183, Pediatrics 161, Dermatology 160, Cardiology 150, Orthopedics 146.
  - Average wait by department: Orthopedics 44.17 (highest), Pediatrics 42.71, Neurology 41.91, Dermatology 41.21, Cardiology 37.64 (lowest).
  - By status: Completed — 572 appointments (71.5%); No-show — 120 (15.0%); Cancelled — 108 (13.5%).
  - Average wait by appointment type: Follow-up 49.38, Check-up 49.07, Consultation 49.01, Emergency 17.11 — emergency appointments wait far less than the other types.
  - Appointments by month: January 132, February 133, March 142, April 138, May 114, June 141.
  - Every Python result matched the SQL results exactly.

## 4. SQL Analysis

The cleaned data was imported into SQLite as table `healthcare_appointments`, and the key questions were answered with SQL (see `healthcare_appointments_queries.sql`):

| Department | Appointments | Average Wait (min) |
| --- | --- | --- |
| Orthopedics | 146 | 44.17 |
| Pediatrics | 161 | 42.71 |
| Neurology | 183 | 41.91 |
| Dermatology | 160 | 41.21 |
| Cardiology | 150 | 37.64 |

| Status | Appointments | Share |
| --- | --- | --- |
| Completed | 572 | 71.5% |
| No-show | 120 | 15.0% |
| Cancelled | 108 | 13.5% |

| Appointment Type | Appointments | Average Wait (min) |
| --- | --- | --- |
| Follow-up | 198 | 49.38 |
| Check-up | 233 | 49.07 |
| Consultation | 179 | 49.01 |
| Emergency | 190 | 17.11 |

Cancelled appointments by department: Pediatrics 25 (most), Cardiology 24, Neurology 22, Dermatology 19, Orthopedics 18. Pediatrics also has the highest missed rate — 53 of its 161 appointments were cancelled or no-show (32.9%).

## 5. Power BI Dashboard

![Healthcare Appointments Analysis](dashboard.png)

> The Power BI file (`healthcare_appointments_dashboard.pbix`) is included in this repository, but GitHub cannot preview it. Open it in Power BI Desktop to explore the visuals. The screenshot above shows the finished dashboard: 2 KPI cards (800 appointments, average wait 41.54 min) and 6 visuals — average wait by department, counts by department, appointments by status, average wait by appointment type, monthly trend, and status by department.

## 6. Business Recommendations

1. **Focus on Pediatrics first** — it has the most cancellations (25) and the highest missed rate (32.9%). A reminder call or message before the appointment could bring this down.
2. **Review Orthopedics scheduling** — it has the longest average wait (44.17 minutes) even though it has the fewest appointments (146).
3. **Protect the fast emergency flow** — emergency appointments wait only 17.11 minutes on average, far below the ~49 minutes for other types. Keep that separate fast track in place.

## Project files

| File | What it is |
| --- | --- |
| `healthcare_appointments_cleaned.csv` | Cleaned appointment data (800 rows) |
| `healthcare_appointments_queries.sql` | SQL queries (SQLite, table `healthcare_appointments`) |
| `healthcare_appointments_analysis.ipynb` | Python analysis and charts (pandas) |
| `healthcare_appointments_dashboard.pbix` | Power BI dashboard |
| `dashboard.png` | Screenshot of the finished dashboard |
| `healthcare-appointments-portfolio.pdf` | Full 12-page portfolio (Excel, SQL, Python, dashboard) |
| `healthcare-appointments-executive-summary.docx` | One-page executive summary |

## How to reproduce

1. Open `healthcare_appointments_cleaned.csv` in Excel to see the cleaned data.
2. Import it into SQLite as table `healthcare_appointments`, then run `healthcare_appointments_queries.sql`.
3. Open `healthcare_appointments_analysis.ipynb` and run the cells in order.
4. Open `healthcare_appointments_dashboard.pbix` in Power BI Desktop.

## Author

Nada Abdul Qader — Junior Data Analyst (Edmonton, AB)
