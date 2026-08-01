# Oil & Gas Production Analytics Dashboard

An end-to-end Data Analytics project analyzing **329,781 oil and gas production records** to identify production trends, high-performing fields, company contributions, county-level patterns, producing-formation performance, and well productivity.

## Dashboard Preview

![Oil & Gas Production Dashboard](screenshots/dashboard.png)

## Business Objective

The project analyzes historical oil and gas production data to answer:

- How has oil and gas production changed over time?
- Which production fields contribute the most oil?
- Which companies contribute the most production?
- Which counties are major production areas?
- Which producing formations contribute the most oil?
- How has oil production per well changed over time?

## Dataset

**New York State Oil and Gas Annual Production**

The dataset contains annual well-level production information including:

- Oil production
- Gas production
- Water production
- Company
- Production field
- County
- Producing formation
- Well identifiers
- Reporting year

## Tech Stack

- Python
- Pandas
- MySQL
- SQL
- Excel
- Power BI

## Project Workflow

```text
Raw Dataset
     ↓
Python Data Cleaning
     ↓
Processed Dataset
     ↓
MySQL Database
     ↓
SQL Analysis
     ↓
Business Insights
     ↓
Power BI Dashboard



Data Preparation

Python and Pandas were used to:

Clean and standardize column names
Convert production fields to numeric values
Handle missing values
Remove duplicate records
Standardize data types
Create derived production metrics
SQL Analysis

The project uses SQL to perform:

Annual production analysis
Field-level production analysis
Company-level production analysis
County-level production analysis
Formation-level production analysis
Well-level production analysis
Year-over-year production growth
Production contribution analysis
Production ranking
Well productivity analysis
Advanced SQL Techniques
Common Table Expressions (CTEs)
Window functions
LAG()
ROW_NUMBER()
DENSE_RANK()
Aggregations
Ranking
Contribution calculations
Power BI Dashboard

The dashboard contains:

Total Oil Production
Total Gas Production
Active Wells
Annual Oil & Gas Production
Top 10 Production Fields
Top 5 Companies by Oil Production
Oil Production by County
Top Producing Formations
Year-over-Year Oil Production Growth
Oil Production per Well
Key Analytical Questions
Production Trends

How has oil and gas production changed across the reporting period?

Field Performance

Which fields contribute the most oil production?

Company Performance

Which companies account for the largest share of oil production?

Geographic Performance

Which counties are the largest producing areas?

Geological Performance

Which producing formations contribute the most oil?

Well Productivity

How does oil production per well change over time?

Project Structure
oil-gas-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│       ├── insights/
│       └── powerbi/
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_production_analysis.sql
│   ├── 03_advanced_analysis.sql
│   ├── 04_business_insights.sql
│   ├── export_insights.py
│   ├── export_powerbi.py
│   └── load_data.py
│
├── excel/
│
├── powerbi/
│   └── oil_gas_dashboard.pbix
│
├── screenshots/
│   └── Screenshot_2026-07-31_224632.png
│
├── .vscode/
│
├── clean_data.py
├── README.md
└── .gitignore




Skills Demonstrated : 

Python
Pandas
SQL
Advanced SQL
MySQL
Excel
Power BI
Data Cleaning
Exploratory Data Analysis
Data Visualization
KPI Analysis
Trend Analysis
Business Intelligence
Analytical Problem Solving