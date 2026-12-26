# Banking Credit Card Customer Analysis

## Project Overview

An end-to-end data analytics project focused on credit card customer behaviour, spending patterns, credit utilisation and customer attrition using MySQL and Power BI.

## Business Objectives

- Analyse customer demographics and spending behaviour.
- Evaluate credit card category performance.
- Identify customer attrition patterns.
- Examine credit utilisation across customer segments.
- Provide actionable customer retention recommendations.

## Tools and Technologies

- **MySQL:** Database management, data validation and business analysis.
- **SQL:** CTEs, CASE statements, aggregations and customer segmentation.
- **Power BI:** Interactive dashboard development and data visualisation.
- **DAX:** KPI measures and calculated columns.
- **Git and GitHub:** Version control and project documentation.

## Dataset

- Source: [Credit Card Customers — Kaggle](https://www.kaggle.com/datasets/sakshigoyal7/credit-card-customers)
- Total customer records: 10,127
- Original columns: 23
- Analytical columns: 21

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Customers | 10,127 |
| Existing Customers | 8,500 |
| Attrited Customers | 1,627 |
| Attrition Rate | 16.07% |
| Total Spending | Approx. 44.60M |
| Average Credit Limit | Approx. 8,631.95 |
| Average Credit Utilisation | Approx. 27.50% |

## Power BI Dashboard

The interactive dashboard includes:

- 5 executive KPI cards
- 5 analytical charts
- 4 interactive dropdown slicers
- 8 DAX measures
- 2 calculated columns

Dashboard visuals cover customer attrition, age distribution, credit card spending, income-based attrition and credit utilisation.

The dashboard file and preview are retained locally pending publication permissions.

## Project Structure

```text
Banking_Credit_Card_Customer_Analysis/
├── sql/
│   ├── 01_database_creation.sql
│   ├── 02_table_creation.sql
│   ├── 03_data_import.sql
│   ├── 04_executive_kpi_analysis.sql
│   ├── 05_customer_demographic_analysis.sql
│   ├── 06_credit_card_performance.sql
│   ├── 07_transaction_utilization_analysis.sql
│   └── 08_customer_attrition_analysis.sql
├── reports/
│   └── Business_Insights.md
├── .gitignore
└── README.md
```

## Business Recommendations

- Monitor customer inactivity and declining transaction frequency.
- Develop targeted customer engagement and retention programmes.
- Evaluate spending and credit utilisation patterns.
- Investigate customer segments with elevated attrition rates.

## Limitations

This project provides descriptive analysis rather than causal or predictive modelling. The dataset is not specifically representative of the UAE banking market.

## Author

**Nagendra Kumar Pradhan**

Data Analyst | SQL | MySQL | Power BI | Python | Excel

[GitHub Profile](https://github.com/Nagenz123-github)