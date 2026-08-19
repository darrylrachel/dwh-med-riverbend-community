# Dataset #1 -- Schema Documentation

Applies to the CLEAN dataset (`Dataset_1_CLEAN.xlsx` and `Dataset_1.sqlite`). Field names and
types are identical between the two.

## Entity-Relationship Overview

```
customers (1) ----< registrations >---- (1) programs
                         |
                         | (1)
                         v
                    attendance (many)

marketing_campaigns (1) ----< registrations   [optional -- many registrations have no campaign]
```

- One customer can have many registrations.
- One program can have many registrations.
- One registration can have many attendance rows.
- One marketing campaign can be attributed to many registrations; not every registration is
  attributed to a campaign (`campaign_id` is nullable).

## Table: customers

| Column | Type | Notes |
|---|---|---|
| customer_id | INTEGER, PK | Unique customer identifier |
| signup_date | DATE (YYYY-MM-DD) | Date the customer account was created |
| age | INTEGER | Age in years |
| segment | TEXT | One of: Youth, Adult, Family, Senior |
| city | TEXT | Customer's home city |
| acquisition_channel | TEXT | How the customer first found the organization |
| gender | TEXT, nullable | Optional self-reported field |
| household_size | INTEGER, nullable | Optional field |
| first_program_date | DATE, nullable | Date of the customer's first registration (null if they never registered) |

## Table: programs

| Column | Type | Notes |
|---|---|---|
| program_id | INTEGER, PK | Unique program-offering identifier |
| program_name | TEXT | Program name (repeats across seasons/years) |
| category | TEXT | One of the 10 program categories |
| location | TEXT | One of the 6 organization locations |
| price | REAL | List price for this offering |
| capacity | INTEGER | Maximum enrollment for this offering |
| program_start | DATE | Season/offering start date |
| program_end | DATE | Season/offering end date |
| instructor_id | INTEGER | Instructor identifier (no separate instructors table) |
| program_status | TEXT | One of: Completed, Active, Upcoming, Cancelled |

## Table: registrations

**Primary transaction table.**

| Column | Type | Notes |
|---|---|---|
| registration_id | INTEGER, PK | Unique registration identifier |
| customer_id | INTEGER, FK -> customers.customer_id | |
| program_id | INTEGER, FK -> programs.program_id | |
| registration_date | DATE | Date of registration |
| amount_paid | REAL | Amount actually paid (after discount) |
| discount_pct | INTEGER | Discount percentage applied (0-100) |
| status | TEXT | One of: Completed, Cancelled, Refunded, Pending |
| payment_method | TEXT | One of: Credit Card, Debit Card, ACH, Cash, Check, Scholarship |
| campaign_id | INTEGER, FK -> marketing_campaigns.campaign_id, nullable | Attributed marketing campaign, if any |

## Table: attendance

| Column | Type | Notes |
|---|---|---|
| attendance_id | INTEGER, PK | Unique attendance-record identifier |
| registration_id | INTEGER, FK -> registrations.registration_id | |
| attendance_date | DATE | Date of the tracked session |
| attended | INTEGER (0/1) in SQLite / BOOLEAN in Excel | Whether the customer attended |
| minutes_attended | INTEGER | Minutes attended (0 if not attended) |

Note: attendance rows only exist for registrations with status `Completed` or `Refunded`, and
only for session dates that had already occurred as of the data horizon end (2026-08-10).
Attendance rows are a sampled set of tracked session check-ins per registration, not
necessarily every single class meeting of a multi-week program.

## Table: marketing_campaigns

| Column | Type | Notes |
|---|---|---|
| campaign_id | INTEGER, PK | Unique campaign identifier |
| campaign_date | DATE | Date the campaign ran |
| channel | TEXT | One of: Facebook, Instagram, Google Ads, Email Newsletter, Direct Mail, Local Print, Community Partner, Referral Program |
| campaign_name | TEXT | Descriptive campaign name |
| spend | REAL | Campaign spend in USD |
| impressions | INTEGER | Impressions delivered |
| clicks | INTEGER | Clicks generated |
| conversions | INTEGER | Conversions (registrations) attributed to the campaign |

Note: `marketing_campaigns.channel` and `customers.acquisition_channel` are related but distinct
taxonomies -- campaign channel is how the org spent marketing dollars; acquisition channel is how
a customer self-reports (or is recorded as) finding the organization. They map conceptually
(e.g. Facebook campaigns drive Facebook-acquired customers) but are not identical fields.

## Primary / Foreign Key Summary

| Table | Primary Key | Foreign Keys |
|---|---|---|
| customers | customer_id | -- |
| programs | program_id | -- |
| marketing_campaigns | campaign_id | -- |
| registrations | registration_id | customer_id -> customers, program_id -> programs, campaign_id -> marketing_campaigns (nullable) |
| attendance | attendance_id | registration_id -> registrations |

All foreign keys are valid (enforced) in the CLEAN dataset and in `Dataset_1.sqlite`
(`PRAGMA foreign_keys = ON`, verified with `PRAGMA foreign_key_check`). The RAW dataset
intentionally contains a small number of broken foreign keys as part of the data-cleaning
exercise.
