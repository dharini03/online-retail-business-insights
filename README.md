\# Online Retail Business Insights Dashboard



\## Project Overview



This project analyses an online retail transaction dataset to identify sales performance, product trends, customer purchasing behaviour and geographical sales patterns.



The project combines Microsoft Excel, PostgreSQL and Power BI to demonstrate data cleaning, data analysis, SQL querying, business metric calculation and interactive dashboard development.



\## Tools and Technologies



\- \*\*Microsoft Excel\*\* – Data quality assessment, data cleaning, transformation and analysis.

\- \*\*PostgreSQL\*\* – Data storage, SQL querying and business analysis.

\- \*\*Power BI\*\* – Interactive dashboard development and data visualisation.

\- \*\*SQL\*\* – Aggregations, joins, filtering, grouping, ranking and customer analysis.

\- \*\*DAX\*\* – Business measures and calculated metrics in Power BI.



## Dataset

**Dataset:** Online Retail

**Original Source:** UCI Machine Learning Repository

**Dataset Link:** https://archive.ics.uci.edu/dataset/352/online+retail

The dataset contains online retail transactions covering December 2010 to December 2011.

### Dataset Statistics

| Description | Records |
|---|---:|
| Original records | 541,909 |
| Exact duplicate records removed | 5,268 |
| Final cleaned records | 536,641 |
| Countries represented | 38 |

The original dataset was used for this project. Data cleaning, transformation and analysis were performed as part of the project workflow.

The dataset/ folder contains the original and cleaned datasets used during the analysis. These files are excluded from the GitHub repository because of their size.



| Description | Records |

|---|---:|

| Original records | 541,909 |

| Exact duplicate records removed | 5,268 |

| Final cleaned records | 536,641 |

| Countries represented | 38 |



The raw and cleaned datasets are maintained separately and are not included in this repository.



\## Project Workflow



\### 1. Data Quality Assessment and Cleaning



\- Examined the dataset for duplicate records and data quality issues.

\- Removed 5,268 exact duplicate records.

\- Reviewed missing customer identifiers and transaction records.

\- Categorised transactions into sales, cancellations, returns/adjustments and financial adjustments.

\- Prepared the cleaned dataset for analysis.



\### 2. Excel Analysis



\- Performed data quality assessment and validation.

\- Documented data cleaning activities.

\- Calculated business metrics and analysed sales performance.

\- Prepared analysis outputs and documented DAX measures.



\### 3. PostgreSQL Analysis



\- Imported the cleaned dataset into PostgreSQL.

\- Developed 15 SQL queries to analyse:

&#x20; - Overall sales performance

&#x20; - Monthly sales trends

&#x20; - Country-wise sales

&#x20; - Top-performing products

&#x20; - Customer purchasing behaviour

&#x20; - Transaction types

&#x20; - Order value and average order value

&#x20; - Customer revenue contribution

&#x20; - Sales by market segment

\- Documented analytical results and business observations.



\### 4. Power BI Dashboard



Developed an interactive dashboard featuring:



\- Total Sales

\- Total Orders

\- Total Customers

\- Average Order Value

\- Monthly Sales Trend

\- Sales by Country

\- Top 10 Products by Sales

\- Sales by Transaction Type

\- Sales by Day of Week



Country and month slicers allow interactive exploration of the report.



\## Key Business Findings



| Metric | Result |

|---|---:|

| Total Sales | 10,631,048.74 |

| Sales Records | 526,051 |

| Identifiable Customers | 4,339 |

| Countries | 38 |

| Average Order Value | 512.96 |

| Repeat Customer Percentage | 65.57% |

| Highest Sales Month | November 2011 |



\## Repository Structure



\- `dashboard/` – Power BI report and dashboard screenshots.

\- `dataset/` – Dataset documentation. Raw and cleaned datasets are excluded.

\- `excel/` – Excel analysis summary workbook.

\- `insights/` – SQL analysis documentation and findings.

\- `sql/` – SQL queries used for the analysis.



\## Key Skills Demonstrated



\- Data cleaning and validation

\- Exploratory data analysis

\- SQL-based business analysis

\- PostgreSQL database operations

\- Business KPI calculation

\- Customer purchasing behaviour analysis

\- DAX measures

\- Power BI dashboard development

\- Data visualisation and business insights

\- Analytical documentation



\## Notes and Limitations



\- December 2011 contains partial-month data, covering only 1–9 December.

\- Customer-level analysis excludes transactions without a recorded CustomerID.

\- Invoice numbers are used as order identifiers.

\- Product rankings are based on StockCode, excluding non-merchandise codes DOT, POST and M.

\- The original dataset is not included in this repository.



\## How to Explore the Project



1\. Review the SQL queries in the `sql/` folder.

2\. Read the analysis documentation in the `insights/` folder.

3\. Explore the Excel workbook in the `excel/` folder.

4\. Open the Power BI report in Power BI Desktop.

5\. Refer to the screenshots in `dashboard/` for a quick overview of the dashboard.

