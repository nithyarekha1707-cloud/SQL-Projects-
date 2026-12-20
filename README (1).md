# SQL Projects

Hi, I'm [Your Name]. These are 3 SQL projects I built in the SQL + AI Masterclass by Vista Tech.

**Tools:** SQL, SQLite, DB Browser for SQLite, Claude

| Project | What it shows | File |
|---|---|---|
| Student Results Database | Building tables, JOIN, GROUP BY | [project_1.sql](project_1.sql) |
| Grocery Sales Analysis | Cleaning and analysing 8,523 records | [project_2.sql](project_2.sql) |
| Employee Attrition Analysis | Using AI for SQL and checking its answers | [project_3.sql](project_3.sql) |

---

## 1. Student Results Database

**Problem:** A school had exam results only on paper and needed a database.

**What I did**
- Created 2 tables, `students` and `marks`, and added the data
- Corrected a wrong mark and removed a test entry
- Joined both tables to make a ranked report with names and totals

**What I found**
- Maths had the lowest class average (64.4). English had the highest (74.8)
- Anu had the highest total, 259 out of 300
- One student had no marks. A LEFT JOIN kept him in the report

**SQL used:** CREATE TABLE, INSERT, UPDATE, DELETE, WHERE, GROUP BY, JOIN, LEFT JOIN

---

## 2. Grocery Sales Analysis

**Problem:** A grocery manager had messy sales data and wanted to know what sells.

**What I did**
- Checked 8,523 sales records
- Found 5 spellings for 2 fat content labels and corrected them
- Checked that no record was lost after cleaning
- Compared sales by item type, city tier and outlet

**What I found**
- Fruits and Vegetables and Snack Foods sell the most, about 29% of total sales together
- Tier 3 cities have the highest total sales because they have more sales records. The average sale is about 141 in every tier
- 8 of the 10 outlets crossed 1 lakh in sales

**SQL used:** ALTER TABLE, UPDATE, SUM, AVG, COUNT, GROUP BY, HAVING, ORDER BY, LIMIT

**Data:** Public Blinkit practice dataset

---

## 3. Employee Attrition Analysis (SQL + AI)

**Problem:** An HR head wanted to know where employees are leaving.

**What I did**
- Wrote a clear prompt to get a first SQL query with AI
- Found a mistake: a query showed 0% for every department because of whole-number division
- Fixed it with `100.0` and checked the result by hand
- Compared employees who work overtime with those who don't

**What I found**
- 237 of 1,470 employees left
- Sales had the highest rate, 20.6%. Human Resources had 19.0% and Research & Development had 13.8%
- 30.5% of employees on overtime left, compared with 10.4% of the others
- Overtime is linked to leaving, but this data does not prove it is the reason

**SQL used:** CASE WHEN, SUM, COUNT, ROUND, GROUP BY, ORDER BY

**Data:** IBM practice dataset, not real employees

---

## How to run these projects

1. Open DB Browser for SQLite and create a new database
2. For projects 2 and 3, import the CSV file first. The steps are at the top of each SQL file
3. Open the SQL file and run it one step at a time

## Contact

LinkedIn: [your LinkedIn link]
