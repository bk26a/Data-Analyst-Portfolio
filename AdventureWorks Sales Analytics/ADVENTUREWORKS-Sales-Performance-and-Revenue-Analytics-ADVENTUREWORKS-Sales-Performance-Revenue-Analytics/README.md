# AdventureWorks-Sales-Analytics-PowerBI

Data Analytics Projects done by Barath Karthikeyan

AdventureWorks – Sales Performance & Revenue Analytics

An end-to-end Data Analytics and Business Intelligence project using SQL Server, Power Query, DAX and Power BI to transform historical sales data into actionable business insights.


1. Project Overview
This project analyzes historical sales data from the AdventureWorksDW2025 data warehouse to evaluate business performance, identify revenue trends, understand customer purchasing behaviour and explore business growth opportunities.
The project features five interactive Power BI dashboard pages that support data-driven decision-making.

Key Business Objectives
•	Analyze overall sales performance and revenue growth.

•	Identify top-performing and underperforming products.

•	Understand customer behaviour and segmentation.

•	Evaluate geographical sales performance.

•	Measure reseller performance and revenue contribution.


2. Dataset
   
Source: Microsoft AdventureWorksDW2025 Data Warehouse
The dataset contains historical sales transactions, customer information, product details, reseller information and geographical data.

Fact Tables

•	FactInternetSales

•	FactResellerSales

Dimension Tables

•	DimCustomer

•	DimProduct

•	DimDate

•	DimGeography

•	DimReseller

•	DimSalesTerritory

•	DimCurrency

•	DimEmployee

The data model uses two sales fact tables connected to relevant dimension tables through a fact constellation schema.


3. Tools and Technologies
   
Tool	Purpose
Microsoft SQL Server	Data extraction, querying and analysis
Microsoft Excel	Preliminary analysis and data validation
Power Query	Data cleaning and transformation
DAX	Business measures and KPI calculations
Microsoft Power BI	Data modelling and interactive visualization
GitHub	Project documentation and version control


4. Project Workflow
   
Step 1 – Data Extraction
•	Explored the AdventureWorksDW2025 database.
•	Extracted relevant fact and dimension tables using SQL.
•	Prepared data for further analysis.

Step 2 – Data Cleaning and Transformation
•	Reviewed data quality and missing values.
•	Standardized column names and data types.
•	Prepared sales values in USD for consistent reporting.
•	Transformed and organized data using Power Query.

Step 3 – Data Modelling
•	Established relationships between fact and dimension tables.
•	Created a dimensional data model to support multi-level analysis.
•	Validated relationships and filter behaviour.

Step 4 – DAX Calculations

Developed business measures and KPIs, including:

•	Total Sales

•	Total Orders

•	Total Customers

•	Total Internet Sales

•	Total Reseller Sales

•	Average Order Value

•	Average Revenue per Customer

•	Product Contribution %

•	Customer Contribution %

•	Reseller Contribution %

•	Year-over-Year Sales Performance

Step 5 – Dashboard Development
Designed five interactive Power BI dashboard pages with KPI cards, charts, geographical maps, slicers and business performance indicators.

Step 6 – Business Insights and Recommendations
Analyzed dashboard results to identify revenue drivers, performance gaps, customer segments and potential business growth opportunities.


6. Power BI Dashboards

Page 1 – Executive Sales Overview

•	Total sales, orders and customers

•	Average order value

•	Monthly and yearly sales trends

•	Year-over-year sales comparison

![Executive Summary](Dashboard%20Screenshots/Executive%20Summary.PNG)

Page 2 – Product Performance

•	Sales by category and subcategory

•	Top 10 and bottom 10 products

•	Product revenue contribution
![Product Performance](Dashboard%20Screenshots/Product%20Performance.PNG)

Page 3 – Customer Insights

•	Unique customer count

•	Customer income segmentation

•	Top customers by revenue

•	Average revenue per customer

•	Customer geographical distribution
![Customer Insights](Dashboard%20Screenshots/Customer%20Insights.PNG)

Page 4 – Geographical Analysis

•	Sales by country

•	Sales by region

•	Sales by territory

•	Geographical revenue distribution
![Geographical Analysis](Dashboard%20Screenshots/Geographical%20Analysis.PNG)

Page 5 – Reseller Performance

•	Total reseller sales

•	Top-performing resellers

•	Reseller contribution percentage

•	Reseller geographical distribution

•	Reseller performance comparison
![Reseller Performance](Dashboard%20Screenshots/Reseller%20Performance.PNG)



5. Key Business Insights
   
•	Bikes account for approximately 86.14% of overall revenue, indicating significant product concentration.

•	Road Bikes are the highest revenue-generating product subcategory.

•	Resellers contribute 72.90% of total revenue, making them the primary sales channel.

•	North America is the highest-performing sales territory.

•	Middle-income customers represent the largest customer segment.

•	2013 recorded the highest annual sales among the displayed years.


9. Business Recommendations
    
•	Prioritize inventory availability for high-performing products.

•	Increase cross-selling opportunities through accessories and complementary products.

•	Develop targeted marketing campaigns based on customer segmentation.

•	Evaluate expansion opportunities in lower-performing geographical markets.

•	Strengthen relationships with high-performing resellers.

•	Diversify revenue by developing the direct internet sales channel.

•	Implement regular KPI monitoring and data quality validation.


6. Repository Structure
   
## Repository Structure
```
AdventureWorks-Sales-Analytics-PowerBI/
│
├── Dashboard Screenshots/
│   ├── Executive Summary.PNG
│   ├── Product Performance.PNG
│   ├── Customer Insights.PNG
│   ├── Geographical Analysis.PNG
│   └── Reseller Performance.PNG
│
├── Documentation/
│   ├── AdventureWorks_Portfolio_Detailed_Report.pdf
│   ├── AdventureWorks_Portfolio_PPT.pptx
│   └── Problem Statement.docx
│
├── PowerBI/
│   └── Sales Analysis DB2025.pbix
│
├── SQL/
│   ├── Dimension_Tables/
│   │   ├── DimCurrency_Cleaned.sql
│   │   ├── DimCustomer_Cleaned.sql
│   │   ├── DimDate_Cleaned.sql
│   │   ├── DimEmployee_Cleaned.sql
│   │   ├── DimGeography_Cleaned.sql
│   │   ├── DimProduct_Cleaned.sql
│   │   ├── DimReseller_Cleaned.sql
│   │   └── DimSalesTerritory_Cleaned.sql
│   │
│   └── Fact_Tables/
│       ├── FactInternetSales_USD1.sql
│       └── FactResellerSales_USD.sql
│
└── README.md
```


7. How to Run This Project
Prerequisites

•	Microsoft SQL Server

•	SQL Server Management Studio (SSMS)

•	AdventureWorksDW2025 database

•	Microsoft Power BI Desktop

Instructions

1.	Clone or download this GitHub repository.
   
2.	Restore the AdventureWorksDW2025 database in SQL Server.
   
3.	Open the SQL scripts using SQL Server Management Studio.
   
4.	Review and execute the scripts in dependency order.
   
5.	Open Sales Analysis DB2025.pbix in Power BI Desktop.
    
6.	Update the database connection through Data Source Settings if required.
    
7.	Refresh the dataset.
    
8.	Explore the interactive dashboards using the available filters and slicers.
    
The existing PBIX file can also be opened to explore the report without refreshing if its imported data is available.


8. Project Deliverables
    
•	Interactive Power BI Dashboard

•	Detailed Project Report

•	Project Presentation

•	Business Problem Statement


9. Skills Demonstrated
    
SQL Data Cleaning 

ETL Power Query 

Data Modelling 

DAX 

Power BI Data Visualization 

Business Intelligence 

Data Validation 

Business Storytelling


10. Conclusion
    
This project demonstrates the complete data analytics lifecycle, from database extraction and data preparation to dimensional modelling, KPI development and interactive dashboard visualization.

The analysis provides actionable insights into sales performance, customer behaviour, product demand, geographical distribution and reseller contributions, demonstrating how business intelligence can support strategic decision-making.



Author   

Barath Karthikeyan | Data Analyst

SQL | Power BI | Business Intelligence
________________________________________
If you find this project useful, consider giving this repository a star.

