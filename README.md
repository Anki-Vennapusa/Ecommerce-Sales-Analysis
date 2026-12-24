# E-Commerce Sales Analysis & Business Intelligence Dashboard

## Project Overview

This project focuses on analysing e-commerce sales data to identify business trends, understand customer purchasing behaviour, evaluate product performance, and generate actionable business insights.

The project demonstrates an end-to-end data analytics workflow using Python, MySQL, Microsoft Excel, and Power BI.

**Dataset:** Simulated E-Commerce Sales Dataset  
**Analysis Period:** January 2025 – December 2025  
**Total Transactions:** 10,000

---

## Project Objectives

- Analyse overall e-commerce sales performance.
- Identify top-performing products and categories.
- Understand monthly and quarterly sales trends.
- Analyse regional sales performance.
- Evaluate customer purchasing behaviour.
- Analyse payment method performance.
- Develop interactive business intelligence dashboards.
- Generate meaningful business insights and recommendations.

---

## Tools & Technologies

| Tool / Technology | Purpose                                          |
| ----------------- | ------------------------------------------------ |
| Python            | Data cleaning and analysis                       |
| Pandas            | Data manipulation                                |
| NumPy             | Numerical operations                             |
| Matplotlib        | Data visualization                               |
| MySQL             | Database management and SQL analysis             |
| Microsoft Excel   | Data analysis and PivotTables                    |
| Power BI          | Interactive dashboards and business intelligence |
| DAX               | Power BI calculations and measures               |
| Git & GitHub      | Version control and project hosting              |

---

## Dataset Description

The dataset contains 10,000 cleaned transaction records and 11 columns.

### Dataset Columns

- Order_ID
- Order_Date
- Customer_ID
- Customer_Name
- Product
- Category
- Quantity
- Unit_Price
- Region
- Payment_Method
- Sales

The dataset is simulated for learning and portfolio demonstration purposes.

---

## Project Workflow

### 1. Data Cleaning Using Python

Performed data cleaning using Pandas.

Activities included:

- Removed duplicate records.
- Handled missing values.
- Replaced missing categorical values with "Unknown".
- Converted Order_Date into datetime format.
- Exported the cleaned dataset.

### 2. Exploratory Data Analysis (EDA)

Performed 18 analytical exercises to understand business performance.

Analysis included:

- Overall sales performance.
- Monthly and quarterly revenue.
- Category-wise revenue.
- Product-wise revenue.
- Regional sales performance.
- Customer purchasing behaviour.
- Payment method analysis.
- Average Order Value (AOV).
- Weekday-wise sales.
- Order value distribution.

### 3. SQL Business Analysis

Created a MySQL database and performed 20 business analysis queries.

SQL concepts used:

- SELECT and WHERE
- GROUP BY and HAVING
- Aggregate functions
- Subqueries
- CASE statements
- Common Table Expressions (CTEs)
- RANK()
- DENSE_RANK()
- ROW_NUMBER()

### 4. Microsoft Excel Analysis

Performed business analysis using Excel.

Activities included:

- Created business KPI calculations.
- Used SUMIF and other Excel functions.
- Created PivotTables and PivotCharts.
- Analysed monthly, category-wise, product-wise, regional and payment-method sales.
- Developed an interactive Excel dashboard with slicers.

### 5. Power BI Dashboard

Developed a two-page interactive Power BI dashboard using DAX measures and slicers.

#### Sales Overview

Key metrics and visualizations:

- Total Revenue
- Total Orders
- Average Order Value
- Total Quantity Sold
- Unique Customers
- Category Revenue Contribution
- Category-wise Revenue Analysis
- Payment Method Analysis
- Regional Sales Performance
- Monthly Revenue Trend

#### Detailed Overview

Detailed business analysis:

- Product-wise Revenue Analysis
- Quarterly Revenue Analysis
- Top 10 Customers by Revenue
- Top 10 Customers by Order Frequency
- Weekday-wise Sales Analysis
- Category-wise Quantity Sold

### Power BI Dashboard Screenshots

#### Sales Overview

![Sales Overview](powerbi/screenshots/sales_overview.png)

#### Detailed Overview

![Detailed Overview](powerbi/screenshots/detailed_overview.png)

---

## Key Business Insights

| Business Metric          |      Finding |
| ------------------------ | -----------: |
| Total Revenue            | ₹3,76,90,080 |
| Total Orders             |       10,000 |
| Average Order Value      |    ₹3,769.01 |
| Total Quantity Sold      |       29,970 |
| Unique Customers         |        1,499 |
| Unique Products          |           25 |
| Highest Revenue Category |     Clothing |
| Highest Revenue Product  |  Smart Watch |
| Best Performing Month    |      October |
| Best Performing Quarter  |           Q4 |
| Best Performing Region   |        South |

### Additional Findings

- Clothing contributed 31.42% of total revenue.
- Electronics contributed 28.39% of total revenue.
- Smart Watch generated ₹53,95,458 in revenue.
- October generated the highest monthly revenue.
- Q4 generated the highest quarterly revenue.
- Cash on Delivery generated the highest revenue among identified payment methods.

---

## Business Recommendations

Based on the analysis, the following recommendations were identified:

1. Review inventory planning for high-performing categories such as Clothing and Electronics.
2. Investigate the sales drivers behind Smart Watch performance.
3. Review pricing, visibility and customer demand for lower-revenue products.
4. Plan marketing campaigns around stronger sales periods.
5. Explore customer retention and loyalty strategies.
6. Investigate regional sales opportunities.
7. Improve data quality by reducing missing customer and transaction information.

---

## Project Folder Structure

```text
Ecommerce-Sales-Analysis/
│
├── dataset/
│   ├── ecommerce_sales.csv
│   └── cleaned_ecommerce_sales.csv
│
├── notebooks/
│   └── 01_data_exploration.ipynb
│
├── src/
│   └── data_analysis.py
│
├── sql/
│   └── ecommerce_sales_analysis.sql
│
├── powerbi/
│   ├── Ecommerce_Sales_Dashboard.pbix
│   └── screenshots/
│       ├── sales_overview.png
│       └── detailed_overview.png
│
├── reports/
│   └── business_insights_report.docx
│
├── requirements.txt
└── README.md
```

---

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from data cleaning and exploratory analysis to SQL querying, Excel reporting, and interactive Power BI dashboard development.

Through this project, practical skills in Python, SQL, Excel, Power BI, data visualization, business intelligence, and analytical thinking were developed.

The project demonstrates how data analysis can transform raw sales data into meaningful business insights that support better decision-making.

---

**Project Category:** Data Analytics  
**Developed as a Data Analytics Portfolio Project**
