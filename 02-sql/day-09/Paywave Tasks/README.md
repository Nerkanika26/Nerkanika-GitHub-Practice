# Day 09 – PayWave KPI Analysis

## Project Overview

In this project, I performed Data Quality Auditing and KPI Analysis using MySQL. The main objective was to identify data quality issues and understand PayWave's business performance using SQL queries.

## Tools Used

- MySQL 8.0
- MySQL Workbench
- SQL

## Part A – Data Quality Audit

Performed data quality checks based on the PayWave Business Requirements Document.

The following issues were checked:

1. Cashback given for failed transactions.
2. Users with missing city values.
3. City name spelling variations.
4. Merchant category spelling variations.
5. Duplicate-posting candidates.
6. Standardization of merchant categories using CASE WHEN.

**Data Quality Audit Results**

- Failed transactions with cashback: [Add count]
- Users with NULL city: [Add count]
- City variations identified: [Add details]
- Merchant category variations identified: [Add details]
- Duplicate-posting candidates: [Add count]
- Standardized merchant categories: 8 categories using CASE WHEN.

## Part B – KPI Analysis

| No. | KPI Analysis | SQL Concepts Used |
|---|---|---|
| 1 | Transaction Status Mix | COUNT, CASE WHEN, GROUP BY |
| 2 | GMV, Successful Payments and Average Ticket by Transaction Type | SUM, COUNT, AVG |
| 3 | Monthly GMV and Monthly Active Users | SUM, COUNT DISTINCT, Date Functions |
| 4 | GMV by Merchant Category | JOIN, CASE WHEN, GROUP BY |
| 5 | Users by KYC Level and Device OS; Average Age by Device | COUNT, AVG, GROUP BY |
| 6 | Weekly Failure Rate by Bank Partner | YEARWEEK, CASE WHEN, HAVING |
| 7 | Cashback Paid by Campaign | SUM, COUNT, GROUP BY |
| 8 | Monthly User Signups by Signup Campaign | COALESCE, COUNT, Date Functions |
| 9 | Estimated MDR Revenue by Merchant | JOIN, SUM, COUNT |

## KPI Results

### 1. Transaction Status Mix

| Transaction Status | Total Transactions | Percentage (%) |
|---|---:|---:|
| Success | 17,187 | 96.22 |
| Failed | 555 | 3.11 |
| Pending | 121 | 0.68 |

**Insight:** Most transactions were successful, accounting for 96.22% of all transactions. Failed transactions accounted for 3.11%.

### 2. GMV and Average Ticket by Transaction Type

| Transaction Type | Total GMV (₹) | Successful Payments | Average Ticket (₹) |
|---|---:|---:|---:|
| P2M | 17,185,833.65 | 9,941 | 1,728.78 |
| P2P | 6,038,960.82 | 2,397 | 2,519.38 |
| Bill Pay | 3,511,758.58 | 1,718 | 2,044.10 |
| Add Money | 1,346,800.00 | 1,723 | 781.66 |
| Recharge | 597,590.00 | 1,408 | 424.42 |

**Insight:** P2M transactions generated the highest GMV of ₹1.72 crore with 9,941 successful payments. P2P transactions had the highest average ticket value of ₹2,519.38.

### 3. Monthly GMV and Monthly Active Users – 2025

| Month No. | Month | Monthly GMV (₹) | Monthly Active Users |
|---:|---|---:|---:|
| 1 | January | 289,794.13 | 108 |
| 2 | February | 410,952.21 | 169 |
| 3 | March | 773,755.53 | 261 |
| 4 | April | 883,143.34 | 313 |
| 5 | May | 1,259,031.53 | 388 |
| 6 | June | 1,594,021.67 | 490 |
| 7 | July | 2,066,100.15 | 550 |
| 8 | August | 2,810,650.00 | 673 |
| 9 | September | 3,748,783.22 | 953 |
| 10 | October | 4,276,862.86 | 907 |
| 11 | November | 4,730,981.66 | 978 |
| 12 | December | 5,836,866.75 | 1,053 |

**Insight:** December recorded the highest monthly GMV of ₹58.36 lakh and the highest monthly active users of 1,053. Monthly GMV showed an increasing trend throughout 2025.

### 4. GMV by Standardized Merchant Category

| Merchant Category | Total GMV (₹) |
|---|---:|
| Other | 9,263,670.33 |
| Grocery | 7,881,046.20 |
| Food | 41,117.12 |

**Insight:** Other category generated the highest GMV of ₹92.63 lakh, followed by Grocery with ₹78.81 lakh. Management can review the merchants grouped under Other to identify opportunities for better category classification and business growth.

### 5. Users by KYC Level and Device OS; Average Age by Device

**Q5(a) – User Count by KYC Level and Device OS**

| KYC Level | Device OS | Total Users |
|---|---|---:|
| Full | Android | 771 |
| Full | iOS | 177 |
| Minimum | Android | 588 |
| Minimum | iOS | 153 |

**Q5(b) – Average User Age by Device OS**

| Device OS | Average Age (Years) |
|---|---:|
| Android | 40.91 |
| iOS | 40.82 |

**Insight:** Android users were higher in number than iOS users in both KYC levels. The average age of Android and iOS users was almost similar.

### 6. Top 5 Worst Bank-Weeks by Failure Rate

| Bank Partner | Bank Week | Total Attempts | Failed Transactions | Failure Rate (%) |
|---|---:|---:|---:|---:|
| Sahyadri Bank | 202537 | 124 | 50 | 40.32 |
| Sahyadri Bank | 202510 | 25 | 3 | 12.00 |
| Kaveri Bank | 202521 | 35 | 4 | 11.43 |
| Deccan Bank | 202528 | 43 | 4 | 9.30 |
| Coastal Bank | 202518 | 34 | 3 | 8.82 |

**Insight:** Sahyadri Bank had the highest weekly failure rate of 40.32% during week 202537, with 50 failed transactions out of 124 attempts. Management should investigate possible payment issues during this period.

### 7. Cashback Paid by Campaign

| Campaign ID | Total Cashback Paid (₹) | Payments with Cashback |
|---|---:|---:|
| CMP04 | 172,480.06 | 1,707 |
| CMP03 | 18,723.35 | 188 |
| CMP02 | 5,463.98 | 172 |
| CMP05 | 2,535.09 | 114 |
| CMP01 | 2,047.22 | 52 |
| NULL (No Campaign) | 0.00 | 0 |

**Insight:** CMP04 had the highest cashback spending of ₹1,72,480.06 across 1,707 payments. Management can review this campaign to understand its impact on successful transactions.

### 8. Monthly User Signups by Signup Campaign

| Year | Month | Signup Source | Total Signups |
|---:|---|---|---:|
| 2025 | January | Organic | 117 |
| 2025 | February | Organic | 107 |
| 2025 | March | Organic | 133 |
| 2025 | April | Organic | 105 |
| 2025 | May | Organic | 137 |
| 2025 | June | Organic | 123 |
| 2025 | July | Organic | 108 |
| 2025 | August | Organic | 124 |
| 2025 | September | CMP03 | 266 |
| 2025 | September | Organic | 84 |
| 2025 | October | CMP03 | 2 |
| 2025 | October | Organic | 118 |
| 2025 | November | Organic | 136 |
| 2025 | December | Organic | 129 |

**Insight:** CMP03 brought in 266 signups during September 2025, making it the highest campaign-based signup result in the displayed data.

### 9. My Own KPI – Estimated MDR Revenue by Merchant

This additional KPI was created to identify merchants contributing the highest estimated MDR revenue.

**Top 10 Merchants**

| Merchant ID | Merchant Name | Successful Payments | Estimated MDR Revenue (₹) |
|---|---|---:|---:|
| M0104 | Venkateswara Organic Store | 4,120 | 64,004.25 |
| M0053 | Star Fashions | 449 | 33,500.63 |
| M0106 | Lakshmi Academy | 86 | 13,784.56 |
| M0043 | Star Electronics | 158 | 9,780.48 |
| M0035 | Sri Electronics | 110 | 7,620.42 |
| M0052 | Sunrise Mobiles | 60 | 5,186.52 |
| M0045 | Ganesh Mobiles | 46 | 3,622.12 |
| M0016 | Sunrise Tuitions | 21 | 3,493.19 |
| M0078 | Sai Bus Booking | 99 | 3,011.52 |
| M0055 | Metro Electronics | 41 | 3,003.69 |

**Business Relevance:** This KPI helps management identify merchants generating the highest estimated MDR revenue. Venkateswara Organic Store generated the highest estimated MDR revenue of ₹64,004.25 from 4,120 successful payments. Management can use this information to understand merchant contribution and plan merchant-focused business strategies.

*Note: MDR revenue is estimated using successful transaction amounts and the merchant MDR percentage. It is not confirmed actual revenue.*

## Key Business Insights

1. **Transaction Performance:** 96.22% of transactions were successful, while 3.11% failed.
2. **Transaction Type:** P2M generated the highest GMV, while P2P had the highest average ticket value.
3. **Monthly Performance:** December recorded the highest GMV of ₹58.36 lakh and 1,053 monthly active users.
4. **Bank Performance:** Sahyadri Bank recorded the highest weekly failure rate of 40.32%, which needs investigation.
5. **Campaign Performance:** CMP04 had the highest cashback spending, while CMP03 recorded 266 campaign-based signups in September 2025.
6. **User Profile:** Android users were higher in number than iOS users across both KYC levels.

## Business Rule Applied

Only transactions with `Success` status were considered for GMV, active users, cashback and MDR calculations, as required by BRL-01.

## Files Submitted

- `dq_audit.sql` – Data quality audit queries.
- `kpis.sql` – Business KPI analysis queries.
- `README.md` – Project documentation and KPI results.

## Learning Outcomes

- Practised SQL aggregate functions such as SUM, COUNT and AVG.
- Learned to use GROUP BY and HAVING for business analysis.
- Used CASE WHEN for conditional calculations and category standardization.
- Practised JOIN operations to combine related tables.
- Used date functions to analyse monthly and weekly business performance.
- Understood how SQL queries help identify data quality issues and business insights.