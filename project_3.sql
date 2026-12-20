/* =====================================================
   PROJECT 3: WHY PEOPLE QUIT, WITH AI
   The HR head says: "People keep quitting.
   Find out where. I need it fast."

   DATA: hr_attrition.csv (IBM practice dataset, not real people)

   IMPORT FIRST:
   1. File > Import > Table from CSV file
   2. Choose hr_attrition.csv
   3. Table name: hr_attrition
   4. Tick "Column names in first line", then OK

   RULE: never paste real employee data into an AI tool
   without permission. Share column names, not rows.
   ===================================================== */


-- =====================================================
-- STEP 1: CHECK THE DATA
-- =====================================================
-- Attrition = 'Yes' means the person left the company.

SELECT COUNT(*) AS employees FROM hr_attrition;

-- RESULT: 1470

SELECT Attrition, COUNT(*) AS employees
FROM   hr_attrition
GROUP BY Attrition;

-- RESULT: No 1233 | Yes 237


/* =====================================================
   STEP 2: WRITE A GOOD PROMPT
   =====================================================
   Copy this into Claude or ChatGPT:

   TABLE:    My SQLite table hr_attrition has the columns Department,
             Attrition (Yes or No), OverTime (Yes or No).
   QUESTION: What percentage of employees left in each department?
   RULES:    Use SQLite. Round to 1 decimal. Highest first.
   OUTPUT:   Give me one query, then explain each line in simple words.
*/


-- =====================================================
-- STEP 3: SPOT THE BUG
-- =====================================================
-- AI can easily give you a query like this. It looks right. Run it.

SELECT Department,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
       / COUNT(*) * 100 AS left_pct
FROM   hr_attrition
GROUP BY Department;

-- RESULT: 0, 0, 0. Nobody quit? Impossible!
-- WHY? 92 / 446 = 0.206. Both are whole numbers,
-- so SQLite drops the .206 and keeps 0.


-- =====================================================
-- STEP 4: FIX IT
-- =====================================================
-- 100.0 has a point. It tells SQLite to keep the decimals.

SELECT Department,
       COUNT(*)                                           AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
             / COUNT(*), 1)                               AS left_pct
FROM   hr_attrition
GROUP BY Department
ORDER BY left_pct DESC;

-- RESULT: Sales 20.6 | Human Resources 19.0 | Research & Development 13.8


/* =====================================================
   STEP 5: 3 CHECKS BEFORE YOU BELIEVE IT
   =====================================================
   1. Does the total match?     446 + 63 + 961 = 1470   YES
   2. Does one row match by hand?   92 / 446 = 20.6%    YES
   3. Does it make sense?       1 in 5 left Sales       YES
*/


-- =====================================================
-- STEP 6: ONE MORE QUESTION
-- =====================================================
-- Prompt: "Now show the same percentage, grouped by OverTime."

SELECT OverTime,
       COUNT(*) AS employees,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
             / COUNT(*), 1) AS left_pct
FROM   hr_attrition
GROUP BY OverTime
ORDER BY left_pct DESC;

-- RESULT: Yes 30.5 | No 10.4
-- TELL HR: people on overtime left nearly 3 times as often. Look there first.
-- BE HONEST: overtime is LINKED to quitting. This does not prove it is the cause.


/* RESUME LINE
   Employee Attrition Analysis | SQL + AI
   Used AI to draft queries on 1,470 records; found and fixed a
   calculation error, then verified results by hand.

   Save this file as project_3.sql */
