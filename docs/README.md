# NovaBank — Banking Transaction & Fraud Detection Analysis

## Project Overview

NovaBank is a SQL-based banking analytics and rule-based fraud monitoring project developed using SQLite.

The project uses simulated banking data to analyse customer accounts, merchant activity, transaction patterns and potentially suspicious transactions.

The objective is to demonstrate practical SQL skills and understand how transaction monitoring can support banking risk analysis.

## Business Objectives

- Analyse customer transaction behaviour.
- Monitor transaction volumes and values.
- Identify high-value transactions.
- Flag potentially suspicious overnight transactions.
- Analyse merchant transaction activity.
- Generate risk-based monitoring alerts.
- Extract insights to support banking operations and risk monitoring.

## Tools & Technologies

- SQL
- SQLite
- SQLiteOnline
- Visual Studio Code
- Git and GitHub

## Database Structure

The project contains five relational tables:

| Table | Description |
|---|---|
| customers | Customer information |
| accounts | Customer bank accounts |
| merchants | Merchant information |
| transactions | Banking transaction records |
| fraud_alerts | Rule-based monitoring alerts |

## SQL Concepts Demonstrated

- SELECT, WHERE and ORDER BY
- INSERT, UPDATE and DELETE
- Aggregate functions: COUNT, SUM, AVG
- GROUP BY and HAVING
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions and RANK()
- CASE statements
- Date and time functions
- Primary and foreign keys

## Fraud Monitoring Methodology

The project applies illustrative monitoring rules to flag transactions for further review:

1. Transactions equal to or above ₹40,000.
2. Transactions occurring between midnight and 5 AM.
3. Transactions meeting both conditions receive a higher monitoring risk level.

Alerts are stored in the fraud_alerts table with risk levels and investigation notes.

**Important:** These rules identify potentially suspicious activity. They do not establish that a transaction is fraudulent. Alerts require further investigation.

## Dataset

The project uses simulated data:

- 5 customers
- 5 accounts
- 5 merchants
- 15 transactions
- Rule-generated fraud monitoring alerts

No real customer or banking information is used.

## Project Structure

```text
novabank-sql-fraud-analysis/
├── data/
│   └── sample_data.sql
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_basic_analysis.sql
│   ├── 04_fraud_detection.sql
│   └── 05_advanced_analysis.sql
├── reports/
│   └── business_insights.md
└── README.md
```

## Key Learning Outcomes

- Building relational databases.
- Writing SQL queries for business analysis.
- Connecting multiple tables using joins.
- Applying rule-based transaction monitoring.
- Using advanced SQL techniques for analytical reporting.
- Documenting and managing a project using GitHub.

## Conclusion

This project demonstrates how SQL can be used to analyse simulated banking transactions and develop basic rule-based monitoring processes to support risk identification and business decision-making.