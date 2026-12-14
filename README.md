# Customer Service Requests Analysis (Excel + SQL)

Analysis of 4,000 home-service requests, built to practice a full data analysis workflow: cleaning, analysis with Pivot Tables, and a dashboard.

> **Note:** The data is **synthetic**. It was generated for practice, modeled on request types typical in a real-estate developer's customer service. It contains no real customer or company data.

## Dashboard

![Dashboard](dashboard.png)

## Business Questions
1. Which request types are the most common?
2. Through which channels do customers contact us?
3. When is demand highest (month and weekday)?

## Dataset
- 4,060 raw rows, 13 columns (ticket ID, date, channel, unit type, request category, status, agent, satisfaction, and more).
- 4,000 rows after cleaning.
- Request categories: Material Entry Permit, AC Maintenance, Plumbing, Pest Control, Water Leak, Electrical, Carpentry, Gas, Pool Permit.

## Data Cleaning (Excel)
- Removed 60 duplicate tickets using `Ticket_ID`.
- Standardized text with `TRIM` and `PROPER`, fixed `AC Maintenance`, and unified `App` into `Mobile App`.
- Filled missing `Unit_Type` and `Agent` values with `Unknown`.
- Kept blanks in `Date_Resolved` and `Satisfaction_1to5` because they are meaningful (open tickets, unrated tickets).
- Converted dates from two mixed text formats (`yyyy-mm-dd` and `dd/mm/yyyy`) into real dates using `IF`, `SEARCH` and `DATE`.
- Added a `Weekday` column using `TEXT`.

## Key Findings
1. **Entry permits are the top request.** Material Entry Permit requests are 29.63% of all tickets (1,185 of 4,000), nearly double the next category (AC Maintenance, 619). About 58.7% of them arrive by phone and only 13.8% through the mobile app, so roughly one in three phone calls is an entry-permit request.
2. **Summer is busier.** June to September averages about 411 tickets per month, roughly 22% higher than the other months (about 337). August is the peak with 442 tickets.
3. **The start of the week is busiest.** Sunday and Monday account for 43.1% of all tickets (1,724 of 4,000). Friday is the quietest day (267).

## Recommendations
- Automate entry-permit requests in the call flow (for example with an AI agent) and promote in-app submission.
- Increase staffing and plan preventive maintenance before summer.
- Schedule more agents at the start of the week.

## Limitations
- The data is synthetic, so findings illustrate the method, not real company performance.
- The data covers January to November 2026 only.
- Automating entry permits would require verifying the owner's identity first.

## Tools
Microsoft Excel: Pivot Tables, PivotCharts, formulas (`TRIM`, `PROPER`, `TEXT`, `IF`, `SEARCH`, `DATE`).

## Files
- `Home_Service_Requests_Practice_Data.xlsx`: raw synthetic data
- `tickets_clean.xlsx`: cleaned data, Pivot Tables and charts
- `dashboard.png`: dashboard screenshot
- `ticket_analysis.sql`: SQL queries

## SQL Analysis (SQL Server)

I repeated the analysis in SQL Server to practice querying. I imported the data, removed duplicate Ticket_IDs with `ROW_NUMBER()`, and checked that the SQL results match the Excel Pivot Tables.

| Question | Result |
|---|---|
| Top request category | Material Entry Permit: 1,185 of 4,000 tickets |
| Requests by channel | Call 2,184 (54.6%), WhatsApp 855, Mobile App 612, Email 349 |
| Busiest weekdays | Sunday 883, Monday 841; Friday lowest with 267 |
| Busiest month | August 442; lowest February 297 |
| Slowest to resolve | Pool Permit about 6.9 days, Carpentry 4.9; Gas fastest at 0.9 |

The queries are in `ticket_analysis.sql`. SQL skills used: `GROUP BY`, `ORDER BY`, `COUNT`, `AVG`, `DATEDIFF`, `ROW_NUMBER()`, subqueries and `CAST`.

Note: `AVG` on integer values truncates decimals in SQL Server, so I cast values to `DECIMAL` before averaging.
