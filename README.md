# **Financial Risk Assessment Using Economic Indicators**

## **Project Overview**

This project focuses on assessing financial risk across 10 countries using economic, banking, fiscal, and external indicators from 2000 to 2025.

The project uses Python for data collection, cleaning, processing, and exploratory data analysis; MySQL and SQL for data storage, validation, and analysis; and Power BI for interactive dashboards and relative financial risk classification.

## **Objectives**

- Analyse key economic and financial indicators across countries.
- Compare economic performance between countries.
- Evaluate banking stability and financial vulnerabilities.
- Examine government debt and external financial risks.
- Develop a relative financial risk score for each country.
- Classify countries into Low, Medium, and High Risk categories.

## **Tools and Technologies**

- Python – Data collection, cleaning, processing, and analysis.
- Pandas and NumPy – Data manipulation and statistical analysis.
- Requests – Retrieving data from the World Bank API.
- Matplotlib and Seaborn – Data visualisation and trend analysis.
- MySQL – Database management and data storage.
- SQL – Data validation, exploration, and analysis.
- ODBC – Connecting MySQL with Power BI.
- Power BI Desktop – Interactive dashboard development.
- Power Query – Data preparation and transformation.
- DAX – Measures, calculations, and risk classification.

## **Dataset Description**

The dataset contains economic and financial indicators for 10 countries over 26 years, from 2000 to 2025.

| Dataset Detail    | Description |
| ----------------- | ----------- |
| Countries         | 10          |
| Indicators        | 20          |
| Years             | 2000–2025   |
| Total Records     | 5,200       |
| Available Values  | 4,053       |
| Missing Values    | 1,147       |
| Data Completeness | 77.94%      |

The dataset includes GDP growth, inflation, unemployment, government debt, non-performing loans, bank capital, external debt, foreign reserves, and other financial indicators.

## **Python Data Collection and Exploratory Data Analysis**

Python was used to retrieve economic and financial indicators from the World Bank API and prepare the data for further analysis.

- Collected 20 economic and financial indicators for 10 countries using the World Bank API.
- Retrieved and structured data using Python Requests.
- Processed and transformed datasets using Pandas and NumPy.
- Checked data types, missing values, duplicate records, and dataset consistency.
- Created a complete country-year-indicator dataset to identify missing observations.
- Performed missing value analysis across countries, indicators, and years.
- Calculated descriptive statistics, including mean, median, standard deviation, minimum, and maximum.
- Analysed historical trends in GDP growth, inflation, government debt, external debt, non-performing loans, and current account balance.
- Created visualisations using Matplotlib and Seaborn.
- Exported cleaned long-format, wide-format, and analysis datasets for SQL and Power BI.

## **Project Workflow**

1. Collected 20 economic and financial indicators for 10 countries using the World Bank API.
2. Cleaned, processed, and validated the dataset using Python, Pandas, and NumPy.
3. Performed exploratory data analysis, missing value analysis, and descriptive statistical analysis.
4. Created historical trend visualisations using Matplotlib and Seaborn.
5. Exported processed datasets and imported them into MySQL.
6. Performed data validation, exploration, and analysis using SQL.
7. Connected MySQL to Power BI using ODBC.
8. Prepared and transformed data using Power Query.
9. Created DAX measures and financial risk calculations.
10. Developed interactive dashboards and classified countries based on their relative financial risk scores.

## **Power BI Dashboard Pages**

### **1. Financial Risk Overview**

Provides an overall view of the dataset, including key performance indicators, indicator trends, country comparisons, and data completeness.

### **2. Country-wise Economic Comparison**

Compares GDP growth, inflation, and unemployment across countries and analyses GDP growth trends over time.

### **3. Banking Risk Analysis**

Examines banking stability through non-performing loans, bank capital, and bank liquidity indicators.

### **4. Fiscal and External Risk Analysis**

Analyses government debt, government expenditure, tax revenue, external debt, foreign reserves, and current account balance.

### **5. Financial Risk Classification**

Presents country-wise financial risk scores, risk categories, and a risk heatmap across economic dimensions.

## **Financial Risk Assessment Methodology**

The project uses selected economic, banking, fiscal, and external indicators to calculate relative country risk scores.

Countries are ranked based on indicator values and their assumed risk direction. The resulting scores are used to classify countries into three categories:

- Low Risk: Score below 33.33
- Medium Risk: Score from 33.33 to below 66.67
- High Risk: Score of 66.67 or above

This is a project-defined comparative assessment and not an official financial risk rating.

## **Data Handling and Limitations**

- Missing values are preserved and excluded from relevant calculations rather than replaced with zero.
- The year 2025 has incomplete observations.
- Government debt data has significant missing values across some countries.
- Historical trend analysis uses available observations through 2024 where applicable.
- Risk scores depend on the selected indicators and assumed risk directions.
- The results represent relative comparisons within this dataset, not predictions of future financial crises.

## **Key Outcomes**

- Collected and analysed 5,200 records across 10 countries and 20 indicators.
- Retrieved economic and financial data using the World Bank API.
- Performed Python-based data cleaning, validation, and exploratory data analysis.
- Generated descriptive statistics and historical trend visualisations.
- Conducted SQL-based data validation and exploratory analysis.
- Developed five interactive Power BI dashboard pages.
- Created a DAX-based relative financial risk scoring model.
- Classified countries into Low, Medium, and High Risk categories.

## **Conclusion**

This project integrates Python, MySQL, SQL, and Power BI to collect, process, analyse, and visualise economic and financial indicators.

Python was used for data collection and exploratory analysis, SQL for database management and analytical queries, and Power BI for interactive visualisation and relative financial risk classification. The project provides a structured approach to comparing country-level economic and financial vulnerabilities.

**Project Title:** Financial Risk Assessment Using Economic Indicators

**Technologies:** Python | Pandas | NumPy | Requests | Matplotlib | Seaborn | MySQL | SQL | Power BI | DAX | Power Query | ODBC
