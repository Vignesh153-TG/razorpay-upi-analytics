# Razorpay-Inspired UPI Payment Analytics

**Data Analytics & Business Intelligence Portfolio Project**  
**Tools:** MySQL, SQL, Power BI, Power Query, DAX  
**Data period:** 2026 synthetic sample data

## Author Details

| Field | Details |
|---|---|
| Student Code | AF05360600 |
| Student Name | Vignesh |
| Training Organization | Anudip Foundation |
| Course | Data Business Analysis |
| Project Name | Razorpay-Inspired UPI Payment Analytics |

## Project Overview

This project analyses a simulated UPI payment ecosystem using ten datasets. It focuses on transaction performance, settlements, merchant liquidity, refunds, disputes, fraud-risk indicators, payouts, and bank/PSP incidents. The report contains five connected Power BI dashboard pages.

**Data disclaimer:** This is an independent educational project. It is not an official Razorpay project and is not affiliated with or endorsed by Razorpay. All records are synthetic and do not represent actual company transactions, customers, operational performance, bank arrangements, fraud outcomes, or service-level agreements.

## Objectives

- Prepare and clean the supplied datasets.
- Explore data using SQL where implemented.
- Build a suitable data model and create business measures in Power BI.
- Develop five interactive dashboards.
- Present findings through clear visuals and business insights.

## Tools Used

| Tool | Purpose |
|---|---|
| MySQL and SQL | Data storage and querying, if used in the final workflow |
| Power BI Desktop | Data modelling and dashboard reporting |
| Power Query | Data cleaning and transformation |
| DAX | KPI and analytical calculations |
| Excel / CSV | Dataset inspection and source files |
| GitHub | Project version control and portfolio sharing |

## Dataset Inventory

| No. | Dataset | Sample rows |
|---:|---|---:|
| 1 | `upi_payments_raw_2026.csv` | 30,000 |
| 2 | `merchant_master_2026.csv` | 120 |
| 3 | `settlement_batches_2026.csv` | 20,100 |
| 4 | `merchant_liquidity_daily_2026.csv` | 7,678 |
| 5 | `bank_settlement_events_2026.csv` | 20,100 |
| 6 | `refunds_disputes_2026.csv` | 2,600 |
| 7 | `bank_psp_downtime_2026.csv` | 320 |
| 8 | `merchant_payout_requests_2026.csv` | 8,000 |
| 9 | `fraud_risk_events_2026.csv` | 4,200 |
| 10 | `banking_calendar_2026.csv` | 365 |

**Total sample volume:** 93,483 rows.  
**Main operational data cutoff:** 15 December 2026. Confirm row counts against the final source files before publishing.

## Power BI Dashboard Screenshots

_Dashboard screenshots are stored in the `Screenshort/` folder. The image links below use the exact filenames in the project folder._

### 1. UPI Transaction Executive Overview

Shows transaction volume, successful payments, success rate, transaction value, payment status distribution, and transaction trends.

![UPI Transaction Executive Overview](Screenshort/Executive%20Overview.png)

### 2. UPI Settlement Performance & Reconciliation

Shows settlement batch performance, delayed settlements, gross versus net settlement, and settlement trends.

![UPI Settlement Performance and Reconciliation](Screenshort/Settlement%20Performance.png)

### 3. Merchant Liquidity & Fraud Risk Analytics

Shows merchant liquidity position, liquidity gaps, stress indicators, and fraud-risk event analysis.

![Merchant Liquidity and Fraud Risk Analytics](Screenshort/Merchant%20Liquidity%20Risk.png)

### 4. Refunds & Disputes Analytics

Shows refund and dispute case volumes, amounts, case types, and status distribution.

![Refunds and Disputes Analytics](Screenshort/Refunds%20%26%20Dispute.png)

### 5. Bank & PSP Operational Performance

Shows provider downtime, incident volume, average and maximum downtime, estimated failed transactions, severity distribution, provider comparisons, incident trends, and incident details.

![Bank and PSP Operational Performance](Screenshort/Bank%20%26%20PSP%20Performance.png)

> The estimated failed-transaction values are synthetic estimates, not verified counts of actual failed UPI payments. Use severity categories exactly as they appear in the source data.

## Project Workflow

1. Import and inspect the ten source datasets.
2. Clean and transform data using Power Query.
3. Build and validate the Power BI data model.
4. Create KPI measures using DAX.
5. Design the five dashboard pages and navigation.
6. Validate visuals, filters, totals, and report navigation.

## Key Areas of Analysis

- UPI transaction success and failure trends.
- Settlement status and settlement delays.
- Merchant liquidity gaps and stress indicators.
- Refund and dispute amounts and case status.
- Fraud-risk event patterns.
- Bank and PSP downtime, incident severity, and estimated impact.

## Limitations

- All datasets are synthetic and cannot be used to infer actual Razorpay performance.
- The report is not real-time unless a live data pipeline and refresh process are implemented.
- MySQL should be described as an implemented data source only if the final Power BI workflow actually connects to it. If the report imports CSV files directly, state that clearly.
- Fraud-risk events are not confirmed fraud losses.
- Final KPI values and relationships should be checked against the source data and final Power BI file.

## Project Files

The repository contains the project datasets, MySQL schema, project documentation, Power BI report, and five dashboard screenshots in the `Screenshort/` folder.

## Conclusion

This project demonstrates a complete business intelligence workflow using synthetic UPI-related data. It showcases data preparation, data modelling, analytical calculations, Power BI visualisation, and business-focused reporting across five dashboard pages.

 
