# Razorpay-Inspired UPI Payment Analytics

> End-to-end Data Analytics & Business Intelligence portfolio project\
> Tools: MySQL, SQL, Power BI, Power Query, DAX\
> Data period: 2026 synthetic sample data\
> Suggested repository: `razorpay-upi-analytics`

## Author Details

  Field                   Details
  ----------------------- -----------------------------------------
  Student Code            \[Enter your Student Code\]
  Student Name            Vignesh
  Training Organization   \[Enter Training Organization\]
  Course                  \[Enter Course Name\]
  Project Name            Razorpay-Inspired UPI Payment Analytics

Replace the bracketed fields with your verified details before
publishing.

## Project Overview

This independent portfolio project analyses a simulated UPI payment
ecosystem using ten synthetic datasets. It demonstrates data
preparation, analytical modelling, SQL concepts, DAX calculations, Power
BI dashboard development, and business-focused interpretation.

**Disclosure:** This is not an official Razorpay project and is not
affiliated with or endorsed by Razorpay. All records are synthetic and
do not represent actual customers, transactions, production performance,
settlement policies, bank arrangements, fraud outcomes, or service-level
agreements.

## Business Problem

Payment operations data can be distributed across transactions,
merchants, settlements, liquidity, refunds, disputes, risk events,
payouts, and provider incidents. This project brings those perspectives
together in a five-page Power BI report to support consolidated
analysis.

## Objectives

1.  Prepare and validate synthetic datasets.
2.  Clean and transform data using Power Query.
3.  Design and validate an analytical data model.
4.  Develop SQL analysis where implemented.
5.  Create DAX measures for business KPIs.
6.  Build five connected Power BI dashboards.
7.  Document assumptions, limitations, and validation steps.

## Technology Stack

  Technology         Purpose
  ------------------ ------------------------------------------------------
  MySQL              Relational storage and SQL analysis, if implemented
  SQL                Data inspection, validation, joins, and aggregations
  Power BI Desktop   Data modelling and dashboard development
  Power Query        Data import, cleaning, and transformation
  DAX                KPI calculations and filter-aware measures
  CSV                Synthetic source datasets
  GitHub             Version control and portfolio publication

> Describe MySQL as implemented only if the final workflow actually
> connects to MySQL. If the PBIX imports CSV files directly, document
> that honestly.

## Solution Architecture

``` text
Synthetic CSV datasets
        |
        v
Data inspection and validation
        |
        v
Power Query transformations
        |
        v
Analytical data model
        |
        +---- MySQL / SQL layer (if implemented)
        |
        v
DAX measures and KPI calculations
        |
        v
Five-page Power BI report
        |
        v
Validation and business interpretation
```

## Dataset Inventory

  -----------------------------------------------------------------------------------------------
                    \# Dataset                                        Sample rows Purpose
  -------------------- ------------------------------------- -------------------- ---------------
                     1 `upi_payments_raw_2026.csv`                         30,000 UPI
                                                                                  transactions,
                                                                                  statuses,
                                                                                  amounts, dates

                     2 `merchant_master_2026.csv`                             120 Merchant
                                                                                  reference data

                     3 `settlement_batches_2026.csv`                       20,100 Settlement
                                                                                  batches, dates,
                                                                                  gross and net
                                                                                  amounts

                     4 `merchant_liquidity_daily_2026.csv`                  7,678 Daily liquidity
                                                                                  and stress
                                                                                  indicators

                     5 `bank_settlement_events_2026.csv`                   20,100 Bank-side
                                                                                  settlement
                                                                                  event records

                     6 `refunds_disputes_2026.csv`                          2,600 Refund and
                                                                                  dispute cases

                     7 `bank_psp_downtime_2026.csv`                           320 Provider
                                                                                  downtime and
                                                                                  incident
                                                                                  records

                     8 `merchant_payout_requests_2026.csv`                  8,000 Merchant payout
                                                                                  requests

                     9 `fraud_risk_events_2026.csv`                         4,200 Risk scores,
                                                                                  bands,
                                                                                  categories,
                                                                                  investigation
                                                                                  status

                    10 `banking_calendar_2026.csv`                            365 Calendar,
                                                                                  weekends,
                                                                                  holidays,
                                                                                  working-day
                                                                                  flags
  -----------------------------------------------------------------------------------------------

**Total sample volume:** 93,483 rows.\
**Main operational data cutoff:** 15 December 2026. Verify counts
against the exact files uploaded.

## Dashboard Pages

### 1. UPI Transaction Executive Overview

-   Total transactions, successful transactions, success rate, and
    successful transaction value.
-   Payment status distribution and daily transaction trend.
-   Overall settlement, liquidity, and fraud indicators.
-   Business questions: What is transaction volume? What proportion
    succeeded? How does value change over time?

### 2. UPI Settlement Performance & Reconciliation

-   Total settlement batches, delayed batches, and delay rate.
-   Batch status distribution and delayed batches by status.
-   Gross versus net settlement and daily net settlement trend.
-   Business questions: How many batches are delayed? How do gross and
    net values compare?

### 3. Merchant Liquidity & Fraud Risk Analytics

-   Opening liquidity, closing liquidity, liquidity gap, and merchants
    under stress.
-   Total fraud-risk events and high-risk events.
-   Liquidity trend, stress distribution, and Top 10 merchants by
    liquidity gap.
-   Business questions: Which merchants have the largest gaps? How many
    unique merchants are stressed?

### 4. Refunds & Disputes Analytics

-   Total refund/dispute cases, refund amount, and dispute amount.
-   Refund versus dispute amount distribution and cases by status.
-   Business questions: What is the case volume and how are cases
    distributed by status?

### 5. Bank & PSP Operational Performance

-   Total downtime minutes and total incidents.
-   Downtime by provider type and incident status distribution.
-   Business questions: Which provider type accounts for the most
    recorded downtime?

## Data Preparation and Quality Checks

-   Compare source and transformed row counts.
-   Verify date, datetime, numeric, text, and Boolean data types.
-   Inspect nulls and duplicate identifiers.
-   Check that no unintended Power Query filters reduce the datasets.
-   Validate timestamp conversions and status/category values.
-   Confirm calculated columns reference existing fields.
-   Reconcile Power BI KPIs with source-level totals.

### Modelling considerations

-   `settlement_batch_id` may repeat across merchants. Validate a
    composite key using `settlement_batch_id` and `merchant_id`.
-   Confirm `payment_id` uniqueness before using it as the one-side of a
    relationship.
-   Refund/dispute amount is represented by `case_amount_inr`;
    `case_type` distinguishes the case type in the supplied schema.
-   Daily liquidity snapshots may repeat merchant IDs. Distinguish
    unique merchants from daily records.
-   Fraud-risk events are not automatically confirmed fraud losses.
-   Validate active/inactive relationship paths in the final PBIX.

## Core DAX Examples

Confirm exact measure names, column names, and status values in the
final PBIX before use.

### UPI Transactions

``` dax
Total Transactions =
COUNTROWS('upi_payments_raw_2026')

Successful Transactions =
CALCULATE(
    [Total Transactions],
    'upi_payments_raw_2026'[payment_status] = "SUCCESS"
)

Failed Transactions =
CALCULATE(
    [Total Transactions],
    'upi_payments_raw_2026'[payment_status] = "FAILED"
)

Success Rate (%) =
DIVIDE(
    [Successful Transactions],
    [Total Transactions],
    0
) * 100

Total Transaction Value =
CALCULATE(
    SUM('upi_payments_raw_2026'[payment_amount_inr]),
    'upi_payments_raw_2026'[payment_status] = "SUCCESS"
)
```

### Settlement

``` dax
Total Settlement Batch Records =
COUNTROWS('settlement_batches')

Total Gross Settlement =
SUM('settlement_batches'[gross_amount_inr])

Total Net Payable =
SUM('settlement_batches'[net_payable_inr])
```

### Liquidity

``` dax
Total Opening Liquidity =
SUM('merchant_liquidity_daily'[opening_liquidity_inr])

Total Closing Liquidity =
SUM('merchant_liquidity_daily'[closing_liquidity_inr])

Total Liquidity Gap =
SUM('merchant_liquidity_daily'[liquidity_gap_inr])
```

### Refunds and Disputes

``` dax
Total Refund Dispute Cases =
COUNTROWS('refunds_disputes')

Total Refund Amount =
CALCULATE(
    SUM('refunds_disputes'[case_amount_inr]),
    'refunds_disputes'[case_type] = "REFUND"
)

Total Dispute Amount =
CALCULATE(
    SUM('refunds_disputes'[case_amount_inr]),
    'refunds_disputes'[case_type] = "DISPUTE"
)
```

### Fraud Risk and Downtime

``` dax
Total Fraud Events =
COUNTROWS('fraud_risk_events')

High Risk Events =
CALCULATE(
    COUNTROWS('fraud_risk_events'),
    'fraud_risk_events'[risk_band] = "HIGH"
)

Total Downtime (Minutes) =
SUM('bank_psp_downtime'[downtime_minutes])

Total Downtime Incidents =
COUNTROWS('bank_psp_downtime')
```

**Percentage formatting:** Either return a 0--1 ratio and format as
Percentage, or multiply by 100 and format as a regular number. Do not do
both.

## Validation Checklist

-   [ ] All ten source datasets are present.
-   [ ] Source and cleaned row counts have been compared.
-   [ ] No unintended filters or data loss remain.
-   [ ] Data types and timestamp conversions are correct.
-   [ ] Relationship cardinality and active status have been reviewed.
-   [ ] KPI cards use the intended measures.
-   [ ] Refund/dispute case card displays a count, not a currency
    amount.
-   [ ] Net payable reconciles to source totals under identical filters.
-   [ ] Incident status visuals display expected categories.
-   [ ] All five page navigation links work.
-   [ ] Screenshots match the final PBIX.
-   [ ] Synthetic-data disclosure is visible.

## Suggested Repository Structure

``` text
razorpay-upi-analytics/
|
|-- README.md
|-- data/
|   |-- README_DATA.md
|   |-- cleaned_upi_payments.csv
|   |-- cleaned_merchant_master.csv
|   |-- cleaned_settlement_batches.csv
|   |-- cleaned_merchant_liquidity.csv
|   |-- cleaned_bank_settlement_events.csv
|   |-- cleaned_refunds_disputes.csv
|   |-- cleaned_bank_psp_downtime.csv
|   |-- cleaned_merchant_payout_requests.csv
|   |-- cleaned_fraud_risk_events.csv
|   |-- cleaned_banking_calendar.csv
|-- sql/
|   |-- 01_create_database_and_tables.sql
|   |-- 02_data_quality_checks.sql
|   |-- 03_business_analysis_queries.sql
|-- powerbi/
|   |-- Razorpay_UPI_Analytics.pbix
|   |-- screenshots/
|-- documentation/
|   |-- Project_Documentation.docx
|   |-- Project_Documentation.pdf
|-- .gitignore
```

Only include files that have actually been created and tested. Do not
list planned SQL scripts as completed work.

## Reproduction Guide

1.  Clone or download this repository.
2.  Review the `data/` folder and confirm required CSVs are present.
3.  If MySQL is part of the implemented workflow, create the database
    and import the datasets.
4.  Run SQL validation scripts, if included.
5.  Open the PBIX file in Power BI Desktop.
6.  Update CSV paths or database connection settings.
7.  Refresh the model and resolve Power Query errors.
8.  Validate relationships and DAX measures.
9.  Test all five pages, filters, and navigation.

Never commit passwords, access tokens, or database credentials.

## Limitations and Assumptions

-   All datasets are synthetic and cannot be used to infer actual
    Razorpay performance.
-   Main operational data cutoff is 15 December 2026.
-   Some dates, holidays, incidents, and business rules are
    illustrative.
-   Settlement batch IDs may need merchant context to be unique.
-   Daily liquidity snapshots can repeat merchant observations.
-   Fraud-risk events are not confirmed fraud losses.
-   The report is not real-time unless a live pipeline and refresh
    process are implemented.
-   Final KPI values must be validated against the exact source files
    and PBIX.

## Future Enhancements

-   Create a reproducible MySQL schema with keys, indexes, and import
    scripts.
-   Build validated bank-to-settlement reconciliation logic.
-   Add calendar working-day and holiday analysis.
-   Add merchant drill-through pages.
-   Improve tooltip pages and dynamic titles.
-   Implement secure scheduled refresh after building a reliable data
    pipeline.
-   Generate a complete data dictionary and repeatable validation log.

## Conclusion

This project demonstrates a practical analytics workflow across UPI
transaction performance, settlement operations, merchant liquidity,
refunds and disputes, fraud-risk events, and bank/PSP incidents. It
showcases data preparation, modelling, SQL and DAX concepts, Power BI
dashboard development, validation, and business communication using
synthetic data.

## License and Usage

This repository is intended for educational and portfolio demonstration.
Do not interpret synthetic records or illustrative calculations as
actual Razorpay business data or operational guidance.
