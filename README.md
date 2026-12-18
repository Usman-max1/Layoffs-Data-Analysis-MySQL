# Layoffs Data Analysis | MySQL

## Project Overview

This project focuses on cleaning and analyzing a global company layoffs dataset using MySQL. The main objective was to prepare raw data for analysis and explore layoffs across companies, industries, countries, and years.

I used SQL to perform data cleaning and exploratory data analysis (EDA), identify important trends, and find companies and industries most affected by layoffs.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## Project Workflow

### 1. Data Cleaning
- Created staging tables to preserve the original raw data.
- Identified and removed duplicate records using `ROW_NUMBER()`.
- Removed extra spaces from company names.
- Standardized industry names, including different Crypto variations.
- Standardized country names.
- Converted the date column from text to DATE format.
- Handled missing industry values using NULL handling and self-joins.
- Retained NULL values where the information was unavailable.
- Removed unnecessary temporary columns.

### 2. Exploratory Data Analysis (EDA)

Explored the cleaned dataset to answer questions such as:

- Which companies recorded the highest layoffs?
- Which industries and countries were most affected?
- How did layoffs change over the years?
- Which companies laid off 100% of their workforce?
- What were the monthly layoffs trends?
- What was the cumulative number of layoffs over time?
- Which five companies had the highest layoffs in each year?

## Key Insights

### Company Analysis
- Amazon recorded the highest overall layoffs with 18,150 employees.
- Google followed with 12,000 layoffs.
- Meta recorded 11,000 layoffs.

![Top Companies](Images/01-top-companies.png)

### Industry Analysis
- Consumer industry recorded the highest layoffs with 45,182.
- Retail followed with 43,613.
- Other and Transportation were also among the most affected industries.

![Industry Analysis](Images/02-industry-analysis.png)

### Country Analysis
- United States recorded the highest layoffs with 256,559.
- India ranked second with 35,993.
- Netherlands followed with 17,720.

![Country Analysis](Images/03-country-analysis.png)

### Yearly Trends
- 2022 recorded the highest layoffs with 160,661.
- 2023 followed with 125,677.
- 2020 recorded 80,998 layoffs.
- 2021 recorded 15,823 layoffs.

![Yearly Trends](Images/04-yearly-trends.png)

### Monthly and Rolling Total Analysis
- January 2023 recorded the highest monthly layoffs with 84,714.
- November 2022 also showed a significant increase with 53,451 layoffs.
- The cumulative layoffs reached 383,159 by March 2023.

![Monthly Rolling Total](Images/05-monthly-rolling-total.png)

### Top 5 Companies Per Year
Used `DENSE_RANK()` with CTEs to identify the five companies with the highest layoffs in each year.

- Uber ranked first in 2020.
- Bytedance ranked first in 2021.
- Meta ranked first in 2022.
- Google ranked first in 2023.

![Top Companies Per Year](Images/06-top-companies-per-year.png)

## SQL Concepts Practiced
- Data Cleaning and Standardization
- Duplicate Detection and Removal
- Aggregate Functions (`SUM`, `MAX`, `MIN`)
- `GROUP BY` and `ORDER BY`
- Common Table Expressions (CTEs)
- Self Joins
- Window Functions (`ROW_NUMBER`, `DENSE_RANK`, `SUM OVER`)
- Date Functions (`STR_TO_DATE`, `YEAR`, `DATE_FORMAT`)

## Project Structure

```text
Layoffs-Data-Analysis-MySQL/
│
├── README.md
│
├── SQL-Scripts/
│   ├── Layoffs-Data-Cleaning.sql
│   └── Layoffs-EDA.sql
│
└── Images/
    ├── 01-top-companies.png
    ├── 02-industry-analysis.png
    ├── 03-country-analysis.png
    ├── 04-yearly-trends.png
    ├── 05-monthly-rolling-total.png
    └── 06-top-companies-per-year.png
```

## Dataset Source
[Kaggle – Layoffs 2022 Dataset](https://www.kaggle.com/datasets/swaptr/layoffs-2022)

## Conclusion

This project helped me strengthen my practical SQL skills by working with real-world data. I gained hands-on experience in data cleaning, handling missing values, writing complex queries, and using window functions to analyze trends and patterns in company layoffs.