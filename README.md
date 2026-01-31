# Hospital Operations Analytics Dashboard
An end-to-end SQL Server + Power BI project analyzing hospital appointments, doctor performance, and revenue trends to simulate a real-world business intelligence workflow.
---

## Project Overview
This project focuses on transforming raw operational data into actionable insights using modern BI practices.

Key objectives:

- Identify doctors with high cancellation and no-show rates  
- Compare appointment outcomes across providers  
- Analyze revenue patterns over time  
- Build a structured data model for reporting  

The project emphasizes **data modeling, business logic, and decision-oriented analytics**, not just visualization.
---
## Tech Stack

**Database:** SQL Server  
**Visualization:** Power BI  
**Language:** SQL, DAX  
---

## Data Architecture
The database follows a **fact-dimension model**.

### Fact Tables:
- fact_appointments  
- fact_billing  

### Dimension Tables:
- dim_doctor  
- dim_patient  
- dim_date  

A staging layer was used to clean and standardize raw CSV data before transformation.
---

## Skills Demonstrated

- Data cleaning and type standardization  
- Dimensional data modeling  
- Writing analytical SQL queries  
- Building DAX measures  
- Designing executive-level dashboards  
- Using tooltip pages for contextual insights  
- Applying conditional formatting to highlight risk areas  

---
## Dashboard Highlights
The Power BI dashboard enables:

- Doctor performance benchmarking  
- Appointment outcome analysis  
- Cancellation rate comparison  
- Revenue trend monitoring  

### Example Insight:
> Some doctors exhibit significantly higher cancellation rates despite having similar appointment volumes, indicating potential scheduling inefficiencies.
---

## How to Recreate This Project
1. Create a SQL Server database named: hospital_bi
2. Run the SQL scripts in order:
  01_staging_tables.sql
  02_dimension_tables.sql
  03_fact_tables.sql
  04_transformations.sql
3. Open the Power BI file:  /powerbi/hospital_operations_dashboard.pbix
4. Update the SQL Server connection and refresh.
   
## Repository Structure
/sql → database creation & transformations
/powerbi → dashboard file
/data → source datasets (if included)
README.md → project documentation

## Author
Omar Shukurov  
Data Analyst  
LinkedIn: https://www.linkedin.com/in/omar-shukurov/
