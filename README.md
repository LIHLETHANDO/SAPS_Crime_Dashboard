# SAPS Crime Analytics Dashboard Package
<img width="2752" height="1536" alt="SAPS_Crime_Dashboard_Infographic" src="https://github.com/user-attachments/assets/bf483f2f-3f04-4c89-a2d1-951fe970aeb4" />
<img width="2752" height="1536" alt="PowerBI_Dashboard_Mockup" src="https://github.com/user-attachments/assets/fb65133d-bf49-4ecd-be10-dd5c67d82845" />


## What's Included

This package contains everything you need to build a professional South African Crime Analytics Dashboard using SQL Server and Power BI.

### Files

| # | File | Description |
|---|---|---|
| 1 | `01_create_database.sql` | Full database schema (7 tables, constraints, indexes) |
| 2 | `02_insert_dimension_data.sql` | Province, crime type, date, police station dimension data |
| 3 | `03_insert_fact_data.sql` | Realistic sample crime statistics (FY 2023/24 & Q4 2024/25) |
| 4 | `04_views_and_procedures.sql` | Pre-built views and stored procedures for Power BI |
| 5 | `05_sample_csv_data.csv` | Flat CSV export for quick Power BI prototyping |
| 6 | `PowerBI_Template_Setup_Guide.md` | Step-by-step Power BI dashboard setup instructions |
| 7 | `SAPS_Crime_Dashboard_Infographic.png` | Dashboard layout preview image (PNG) |
| 8 | `PowerBI_Dashboard_Mockup.png` | Power BI dashboard visual mockup (PNG) |
| 9 | `README.md` | This file |

## Quick Start

### 1. Deploy Database
```sql
-- Run scripts in order:
-- 1. 01_create_database.sql
-- 2. 02_insert_dimension_data.sql
-- 3. 03_insert_fact_data.sql
-- 4. 04_views_and_procedures.sql
```

### 2. Build Power BI Dashboard
- Follow `PowerBI_Template_Setup_Guide.md`
- Use `05_sample_csv_data.csv` for quick prototyping
- Connect to SQL Server for live data

## Data Sources
- Stats sourced from SAPS quarterly crime statistics (gov.za)
- 2024/25 Q4 data reflects reported trends: murder down 9.8% nationally, GBV remains high
- 22 sample police stations across all 9 provinces

## Dashboard Pages
1. **Executive Overview** - National KPIs, map, top crimes
2. **Provincial Breakdown** - Province-level drill-down
3. **GBV & Contact Crime** - Gender-based violence analysis
4. **Operations & Hotspots** - Police station maps, Operation Shanela stats
5. **Trends & Analysis** - Time series, YoY comparison, forecasting

## Technology Stack
- **Database:** Microsoft SQL Server 2019+ / Azure SQL
- **BI Tool:** Microsoft Power BI Desktop
- **Data Model:** Star schema (3 fact tables, 4 dimension tables)
- **Sample Data:** FY 2023/24 annual + Q4 2024/25 quarterly

## License
This is a sample analytics package for demonstration and educational purposes.
