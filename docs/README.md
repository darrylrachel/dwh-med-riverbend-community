# Dataset #1 -- Riverbend Community Recreation Alliance

## Business Scenario

Riverbend Community Recreation Alliance is a fictional community recreation organization
operating youth and adult recreation programs across six locations: **Riverbend Central**,
**North Ridge**, **Lakeside Park**, **Eastgate**, **Millbrook**, and **Southport**.

The organization runs programs across ten categories -- Basketball, Soccer, Swimming, Tennis,
Fitness, Arts, Summer Camps, After-School Programs, Pickleball, and Family Recreation -- and
wants to understand registration performance, revenue, customer behavior, program performance,
attendance, marketing effectiveness, location performance, seasonal trends, customer
acquisition, and retention/engagement.

The data covers **January 2023 through August 2026** (2026 is a partial year). It was generated
to feel like a realistic export from a mid-size operational system: most records are clean and
sensible, but the export carries the kind of everyday mess real systems accumulate -- duplicate
records, missing values, inconsistent category names, malformed dates, a handful of impossible
values, and a few broken relationships between tables.

**This README will not tell you what the data shows.** The organization's real performance
patterns -- which programs, locations, and channels are winning or struggling, and why -- are
there for you to discover through analysis, not read here.

## Dataset Purpose

This is a training project for practicing the full junior-analyst workflow:

```
Raw Data -> Data Cleaning -> SQL -> Exploratory Analysis -> Visualization ->
Data Storytelling -> Business Recommendations
```

## Files in This Project

| File | Description |
|---|---|
| `Dataset_1_RAW.xlsx` | The messy, as-exported dataset. **Start here.** |
| `Dataset_1_CLEAN.xlsx` | A fully cleaned version of the same underlying data. Ground truth -- don't open until you've done your own cleaning. |
| `Dataset_1_ANSWER_KEY.xlsx` | Cleaning answer key + business-question answer key. Don't open until you're ready to check your work. |
| `Dataset_1.sqlite` | SQLite database built from the CLEAN tables, ready to query. |
| `SCHEMA.md` | Table structure, data types, primary/foreign keys, and relationships. |
| `README.md` | This file. |

## Table Descriptions

- **customers** -- one row per person who has ever signed up with the organization (whether or
  not they went on to register for a program). Fields include signup date, age, segment, home
  city, acquisition channel, and demographic info.
- **programs** -- one row per specific program offering (a named program at a specific location,
  for a specific season/date range). The same program name repeats across seasons and years.
- **registrations** -- the primary transaction table. One row per customer's registration for a
  program, including amount paid, discount, payment method, status, and (where applicable) the
  marketing campaign it's attributed to.
- **attendance** -- tracked session check-ins for registrations that proceeded (Completed or
  Refunded). Each registration can have multiple attendance rows.
- **marketing_campaigns** -- one row per marketing campaign run, with channel, spend,
  impressions, clicks, and conversions.

See `SCHEMA.md` for full field-level detail, types, and keys.

## Row Counts (CLEAN version)

| Table | Rows |
|---|---|
| customers | 10,500 |
| programs | 172 |
| registrations | 39,791 |
| attendance | 111,233 |
| marketing_campaigns | 778 |

The RAW version has a small number of additional duplicate rows on top of these counts (see
`Dataset_1_ANSWER_KEY.xlsx` -> `Cleaning_Issues` once you're ready to check your work).

## Learning Objectives

By working through this project you will practice:

1. Auditing a raw export for data-quality problems before trusting it
2. Making and documenting defensible cleaning decisions (fix vs. flag vs. drop)
3. Loading cleaned data into a relational database and querying it with SQL
4. Exploratory data analysis across multiple related tables
5. Building visualizations/dashboards that support a business narrative
6. Writing a data story for a non-technical, executive audience
7. Turning analysis into concrete, prioritized business recommendations

## Recommended Workflow

1. **Open only `Dataset_1_RAW.xlsx`.** Do not open the CLEAN or ANSWER KEY files yet.
2. Inspect each sheet. Look for duplicates, missing values, inconsistent categories, invalid
   dates, impossible values, and mismatched foreign keys between tables.
3. Build your own cleaned dataset (Excel, Python/pandas, R -- your choice).
4. Load your cleaned data into SQLite (you can build your own database file, or load your
   cleaned tables into a copy of `Dataset_1.sqlite`).
5. Answer the business questions using SQL.
6. Do exploratory analysis: distributions, trends, segment comparisons, correlations.
7. Build visualizations or a simple dashboard.
8. Write a short data story for an executive audience -- lead with the "so what," not the
   methodology.
9. **Only now**, open `Dataset_1_ANSWER_KEY.xlsx` and compare your results.

## Rules for the Exercise

- Don't open `Dataset_1_CLEAN.xlsx`, `Dataset_1_ANSWER_KEY.xlsx`, or inspect `Dataset_1.sqlite`
  until you've produced your own cleaned dataset and attempted the business questions.
- The RAW and CLEAN datasets represent the **same underlying business data** -- CLEAN is not an
  independently generated dataset, and every answer in the answer key is calculated directly
  from CLEAN.
- Not every "messy-looking" value is necessarily wrong -- part of the exercise is deciding what's
  a genuine data-quality problem versus legitimate business variation (e.g. a real outlier).
- There is no single "correct" cleaning approach for every edge case. The answer key documents
  the reasoning behind its choices so you can compare your judgment, not just your row counts.
