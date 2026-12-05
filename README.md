# SaaS Billing Data Cleaning & MRR Analysis (PostgreSQL)

## Project Overview
This project demonstrates an end-to-end SQL data-cleaning and transformation pipeline built in **PostgreSQL (pgAdmin)**. Using simulated raw SaaS customer and subscription tables, the pipeline standardizes messy records into clean staging views (`stg_`) before calculating accurate Monthly Recurring Revenue (MRR) metrics.

## Data Quality Issues Solved
- **Duplicate Records:** Deduplicated customer and subscription entries using `ROW_NUMBER()` window functions with deterministic `ORDER BY` tie-breakers rather than relying on `DISTINCT`.
- **Inconsistent Text & Whitespace:** Standardized IDs (`UPPER(TRIM())`), normalized customer names (`INITCAP` + regex whitespace collapsing), and mapped country variations (`USA`, `United States`, `KE`, `Kenya`, `UK`) into ISO codes.
- **Mixed Date Formats:** Validated and parsed five different raw date string formats (and literal `"NULL"` text) into proper `DATE` types using regular expressions (`~`) and `TO_DATE()`.
- **Dirty Currency & Invalid Rates:** Stripped currency symbols and text (`$`, `USD`) via `REGEXP_REPLACE()`, cast valid values to `NUMERIC`, and excluded non-numeric (`N/A`) and negative (`-29.00`) rates.
- **Referential Integrity (Orphan Records):** Excluded orphan subscriptions (such as `CUST-999`) by joining `stg_subscriptions` against `stg_customers`.

## Repository Structure
0. **`00_schema_and_seed.sql`** — Creates the raw tables (`raw_customers`, `raw_subscriptions`, `raw_payments`) and inserts the messy seed data so anyone can recreate the database from scratch.
1. **`01_staging_views.sql`** — Builds `stg_customers` and `stg_subscriptions` using modular Common Table Expressions (CTEs) to clean, type-cast, deduplicate, and validate raw tables.
2. **`02_business_questions.sql`** — Queries the staging views to answer core SaaS business questions.

## Key Deliverables & Findings

### Question 1: Master Customer Directory (VP of Operations)
- Built a deduplicated, standardized customer directory (`stg_customers`) featuring uppercase IDs, title-cased names, regex-validated lowercase emails, standardized ISO country codes (`US`, `KE`, `UK`, `UNKNOWN`), and a true `DATE` column parsed across five raw date formats.
- Filtered out unidentifiable blank and header ghost records, and resolved duplicate `customer_id` rows by retaining the record with the earliest valid `signup_date`.

### Question 2: True Active MRR by Plan Tier
After filtering for `status = 'ACTIVE'`, ignoring invalid (`N/A`) and negative (`-29.00`) rates, deduplicating subscription IDs, and excluding orphan customer records (`CUST-999`):

| Plan Tier | Active Subscriptions | Monthly Revenue (USD) |
| :--- | :---: | :---: |
| **Basic** | 11 | $1,853.50 |
| **Pro** | 2 | $198.00 |
| **Enterprise** | 13 | $2,382.00 |

### Question 3: Net Collected Cash vs. Refunds by Country (Head of Billing)
- Joined `raw_payments` across `stg_subscriptions` and `stg_customers` to resolve country-specific regional date formats (`DD/MM/YYYY` for `KE`/`UK` vs. `MM/DD/YYYY` for `US`), deduplicated transaction IDs (`PAY-9001`), and normalized mixed-sign refund entries using `ABS()`.

| Country | Gross Succeeded Payments (USD) | Total Refunds (USD) | Net Collected Revenue (USD) |
| :--- | :---: | :---: | :---: |
| **KE** | $2,568.00 | $784.50 | $1,783.50 |
| **US** | $2,353.00 | $598.50 | $1,754.50 |
| **UK** | $1,824.50 | $627.50 | $1,197.00 |
| **Total** | **$6,745.50** | **$2,010.50** | **$4,735.00** |

| **Total Active MRR** | **26** | **$4,433.50** |

## Tools & SQL Concepts Used
- **Database:** PostgreSQL / pgAdmin 4
- **Techniques:** Common Table Expressions (CTEs), Window Functions (`ROW_NUMBER`), Regular Expressions (`REGEXP_REPLACE`, `~`), Type Casting, Views (`CREATE OR REPLACE VIEW`), `INNER JOIN`, Conditional Sorting (`CASE`).

### Question 4: Subscription Revenue Leakage Audit (Revenue Operations)
- Left-joined `stg_subscriptions` (`status = 'ACTIVE'`) against `stg_payments` to preserve unbilled accounts, using `COALESCE()` with `FILTER (WHERE ...)` and `ABS()` to calculate net cash collected (`SUCCEEDED` minus `REFUNDED`) alongside succeeded payment counts per subscription.

| Customer ID | Full Name | Subscription ID | Monthly Rate (USD) | Total Net Paid (USD) |
| :--- | :--- | :--- | :--- | :--- |
| `CUST-XXX` | Customer Name | `SUB-XXX` | $0.00 | $0.00 |
