# SAPS Crime Analytics Dashboard
<img width="2752" height="1536" alt="PowerBI_Dashboard_Mockup" src="https://github.com/user-attachments/assets/3fd4248e-ce88-44a3-b0f0-c6b7643b9fac" />


A South African crime analytics project built with Microsoft SQL Server and Power BI. The goal of this project is to turn crime statistics into an interactive dashboard that makes it easier to identify crime patterns, compare provinces, analyse hotspots, and understand changes over time.

This project was created as a portfolio project to demonstrate practical skills in SQL, data modelling, data analysis, Power BI, and dashboard design.

## Project Overview

Crime data can be difficult to understand when it is presented only as large tables or quarterly reports. This project takes structured crime statistics and transforms them into an analytics solution with:

- A SQL Server database
- A dimensional/star-schema data model
- Crime, province, police station, and date dimensions
- SQL views and stored procedures for reporting
- A Power BI dashboard
- Provincial and police-station analysis
- Crime trend analysis
- GBV and contact-crime analysis
- Interactive filtering and drill-downs

## What's Included

| File | Description |
|---|---|
| `01_create_database.sql` | Creates the SQL Server database, tables, constraints, and indexes |
| `02_insert_dimension_data.sql` | Loads province, crime type, date, and police station dimension data |
| `03_insert_fact_data.sql` | Loads the project's sample crime statistics |
| `04_views_and_procedures.sql` | Creates reporting views and stored procedures for analytics |
| `05_sample_csv_data.csv` | Flat-file version of the sample data for quick Power BI prototyping |
| `PowerBI_Template_Setup_Guide.md` | Step-by-step instructions for building the Power BI dashboard |
| `SAPS_Crime_Dashboard_Theme.json` | Power BI theme configuration |
| `SAPS_Crime_Dashboard_Infographic.png` | Dashboard layout/infographic reference |
| `PowerBI_Dashboard_Mockup.png` | Power BI dashboard visual reference |
| `README.md` | Project documentation |

## Dashboard Pages

### 1. Executive Overview

Provides a high-level view of national crime activity, including:

- Total reported crimes
- Murder statistics
- Contact crime indicators
- Crime trends
- Top crime categories
- Provincial comparisons
- Key performance indicators

### 2. Provincial Breakdown

Allows users to compare crime activity across South Africa's nine provinces.

The page focuses on:

- Total crimes by province
- Crime categories by province
- Provincial rankings
- Year-over-year changes
- Drill-down analysis

### 3. GBV & Contact Crime

Focuses on crime categories connected to gender-based violence and contact crime.

The dashboard helps highlight:

- Reported GBV-related crime categories
- Contact crime trends
- Provincial differences
- Changes between reporting periods

The analysis is intended for educational and analytical purposes and should not be interpreted as a complete representation of the social causes or prevalence of crime.

### 4. Operations & Hotspots

Examines crime activity at police-station level and provides a geographic view of potential hotspots.

This page demonstrates how location-based crime data can support:

- Police station comparisons
- Hotspot identification
- Operational analysis
- Geographic filtering

### 5. Trends & Analysis

Provides a time-based view of crime activity.

It includes:

- Monthly/quarterly trends where available
- Year-over-year comparisons
- Crime category trends
- Increase/decrease analysis
- Forecasting concepts

## Data Sources

The project is designed around South African Police Service (SAPS) crime statistics and related publicly available government information.

The included dataset contains sample/portfolio data representing FY 2023/24 and Q4 2024/25 reporting periods.

**Important:** The included SQL and CSV data should be treated as demonstration data unless individual figures have been independently verified against the original SAPS publication. This project is not intended to replace official SAPS statistics.

For production or research use, the dashboard should be refreshed using the latest official SAPS datasets and the source publication for each reporting period should be documented.

## Technology Stack

- **Database:** Microsoft SQL Server
- **BI & Visualisation:** Microsoft Power BI Desktop
- **Data Modelling:** Star schema
- **SQL:** T-SQL
- **Data Preparation:** SQL Server / Power Query
- **Visualisation:** Power BI
- **Data Format:** CSV / relational SQL tables
- **Reporting:** SQL views and stored procedures

## Data Model

The database follows a dimensional modelling approach rather than keeping everything in one large table.

The model contains:

- Fact tables containing measurable crime and operational information
- Province dimension
- Crime type dimension
- Date dimension
- Police station dimension

This structure makes the data easier to query and works well with Power BI's analytical model.

## How to Run the Project

### Step 1: Create the Database

Open SQL Server Management Studio and run:

```text
01_create_database.sql
```

This creates the required database structure.

### Step 2: Load Dimension Data

Run:

```text
02_insert_dimension_data.sql
```

This populates the supporting dimension tables.

### Step 3: Load Crime Data

Run:

```text
03_insert_fact_data.sql
```

This loads the sample fact data.

### Step 4: Create Reporting Objects

Run:

```text
04_views_and_procedures.sql
```

This creates the views and stored procedures used for reporting and Power BI integration.

### Step 5: Connect Power BI

Open Power BI Desktop and connect to the SQL Server database.

Alternatively, use:

```text
05_sample_csv_data.csv
```

if you want to prototype the dashboard without configuring SQL Server first.

### Step 6: Build the Dashboard

Use:

```text
PowerBI_Template_Setup_Guide.md
```

for the recommended dashboard structure, measures, visuals, filters, and layout.

The included theme file can also be imported into Power BI to keep the dashboard design consistent.

## Example Questions the Dashboard Can Answer

The dashboard is designed to answer practical analytical questions such as:

- Which provinces have the highest reported crime volumes?
- Which crime categories are most frequently reported?
- How has crime changed between reporting periods?
- Which police stations appear as high-volume locations in the sample?
- Which provinces experienced the largest increases or decreases?
- What trends can be observed in contact crime?
- How can crime data be explored geographically?
- Which crime categories require further investigation?

## Challenges During Development

One of the main challenges was working with crime statistics that are naturally complex and reported across different geographic and time levels.

Some of the challenges addressed in this project included:

- Designing a database structure that could support multiple types of crime analysis
- Keeping relationships between fact and dimension tables consistent
- Handling different reporting periods
- Making SQL data easy to consume in Power BI
- Designing dashboard visuals that communicate information without overwhelming the user
- Choosing useful KPIs instead of displaying too many unrelated metrics
- Making provincial and police-station comparisons easy to explore
- Distinguishing between sample data and verified official statistics

Another important challenge was balancing technical complexity with usability. A dashboard can contain many calculations and visuals, but if users cannot quickly understand what the numbers mean, the analysis becomes less useful.

## What I Learned

This project helped strengthen my practical understanding of:

- SQL database design
- T-SQL queries
- Primary and foreign keys
- Indexing
- Star-schema modelling
- Fact and dimension tables
- SQL views
- Stored procedures
- Data cleaning and preparation
- Power BI data modelling
- DAX measures
- Interactive dashboard design
- Geographic visualisation
- Trend analysis
- Data storytelling
- Translating a real-world problem into an analytics solution

It also reinforced the importance of documenting data sources and understanding the limitations of a dataset before drawing conclusions from it.

## Future Improvements

If this project were developed further, I would add:

- Automated ingestion of new SAPS quarterly releases
- More historical years for stronger trend analysis
- More complete police-station coverage
- Automated data validation
- Additional socioeconomic datasets
- Crime-rate calculations using population data
- Advanced DAX measures
- More detailed geographic mapping
- Scheduled Power BI refresh
- Role-based access for different users
- A data pipeline for automated ETL
- More robust forecasting and anomaly detection
- A web-based version of the dashboard

## Project Purpose

This is a portfolio and educational analytics project. It demonstrates how SQL Server and Power BI can be combined to build a practical data analytics solution around a real-world South African problem.

The dashboard should be used to explore patterns in the supplied dataset rather than to make claims about crime beyond what the underlying data supports.

## License

This project is provided for educational and portfolio demonstration purposes.

Please verify all crime statistics against the original SAPS publications before using them for academic research, journalism, policy decisions, or other official purposes.
 ## Lihlethando Funde
