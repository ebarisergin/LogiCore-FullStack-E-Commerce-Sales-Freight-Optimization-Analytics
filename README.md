🚚 LogiCore Analytics – E-Commerce Freight Optimization Dashboard

A complete Business Intelligence project built with SQL, Excel, and Power BI to analyze logistics operations and optimize freight performance for an e-commerce company.

📌 Project Overview

This project simulates a logistics data warehouse for an international freight company. The workflow includes:

Designing a relational database
Creating analytical SQL queries
Building an interactive Power BI dashboard
Visualizing shipment performance and logistics KPIs

The project demonstrates an end-to-end BI pipeline from raw data to executive-level reporting.

📂 Project Structure
📦 LogiCore-Analytics
│
├── 📄 logicore_analytics_dw_queries.sql
│      SQL scripts for database creation, sample data, and analytical queries
│
├── 📊 LogiCore_Mega_Data.xlsx
│      Source dataset used for Power BI
│
├── 📈 ECom_Freight_Optimization_Dashboard.pbix
│      Interactive Power BI dashboard
│
└── README.md
🛠 Technologies Used
Microsoft SQL Server (SQL)
Microsoft Excel
Power BI
Data Warehouse Modeling
Data Visualization
📊 Dashboard Highlights

The dashboard provides insights into:

Total Shipments
Freight Cost Analysis
Delivery Performance
Shipment Status Distribution
Customer Type Analysis
Transportation Mode Performance
Route-Based Performance
Weight & Volume Analysis
🗄 Database Design

The project uses a simple star-schema style model consisting of:

Fact Table
Fact_Shipments
Shipment ID
Order Date
Loading Date
Delivery Date
Freight Cost
Weight
Volume (Desi)
Customer Type
Shipment Status
Dimension Table
Dim_Routes
Route ID
Origin
Destination
Transportation Mode
Target Delivery Time
📈 Example Business Questions

The SQL analysis answers questions such as:

Which transportation mode generates the highest freight cost?
Which routes have the longest delivery duration?
How many shipments were delivered on time?
What is the average freight cost by customer type?
Which destinations receive the highest shipment volume?
🎯 Project Goals
Practice Data Warehouse design
Write analytical SQL queries
Build interactive Power BI dashboards
Perform logistics KPI analysis
Demonstrate Business Intelligence workflow
📷 Dashboard Preview

<img src="powerbiss.PNG" alt="Power BI Dashboard" width="100%">
<img src="powerbiss2.PNG" alt="Power BI Dashboard" width="100%">

🚀 Skills Demonstrated
SQL Data Modeling
SQL Joins
Aggregate Functions
KPI Analysis
Power BI Data Modeling
DAX Measures
Interactive Dashboard Design
Business Intelligence
Logistics Analytics
📌 Future Improvements
Larger dataset (100K+ records)
Time Intelligence with DAX
Forecasting
Cost optimization analysis
Geographic shipment maps
Advanced KPI scorecards