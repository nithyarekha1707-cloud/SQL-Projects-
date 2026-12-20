/* =====================================================
   PROJECT 2: GROCERY SALES, FROM MESSY DATA
   The grocery manager says: "8,523 rows of sales,
   and it's a mess. What is selling?"

   DATA: grocery_sales.csv (public Blinkit practice dataset)

   IMPORT FIRST:
   1. File > Import > Table from CSV file
   2. Choose grocery_sales.csv
   3. Table name: blinkit
   4. Tick "Column names in first line", then OK
   ===================================================== */


-- =====================================================
-- STEP 1: CHECK WHAT YOU GOT                      (DQL)
-- =====================================================


SELECT COUNT(*) AS total_rows FROM blinkit;

-- RESULT: 8523. Always check the count first.

SELECT * FROM blinkit LIMIT 10;

-- LIMIT 10 shows only the first 10 rows.


-- =====================================================
-- STEP 2: GIVE THE COLUMNS EASY NAMES             (DDL)
-- =====================================================
-- Short names are faster to type. Run this step only once.

ALTER TABLE blinkit RENAME COLUMN Item_Fat_Content     TO fat_content;
ALTER TABLE blinkit RENAME COLUMN Item_Type            TO item_type;
ALTER TABLE blinkit RENAME COLUMN Total_Sales          TO sales;
ALTER TABLE blinkit RENAME COLUMN Outlet_Location_Type TO city_tier;
ALTER TABLE blinkit RENAME COLUMN Outlet_Identifier    TO outlet;


-- =====================================================
-- STEP 3: FIND THE MESS                           (DQL)
-- =====================================================
-- How many types of fat content should there be? Guess first.

SELECT fat_content, COUNT(*) AS records
FROM   blinkit
GROUP BY fat_content;

-- RESULT: 5 spellings! LF, Low Fat, low fat, Regular, reg
-- A person knows they are the same. SQL does not.


-- =====================================================
-- STEP 4: CLEAN IT                                (DML)
-- =====================================================

UPDATE blinkit
SET    fat_content = 'Low Fat'
WHERE  fat_content IN ('LF', 'low fat');

UPDATE blinkit
SET    fat_content = 'Regular'
WHERE  fat_content = 'reg';

SELECT fat_content, COUNT(*) AS records
FROM   blinkit
GROUP BY fat_content;

-- RESULT: Low Fat 5517 | Regular 3006
-- CHECK: 5517 + 3006 = 8523. Nothing lost.
-- Press WRITE CHANGES (COMMIT).


-- =====================================================
-- STEP 5: 4 KEY NUMBERS FOR THE MANAGER           (DQL)
-- =====================================================

SELECT ROUND(SUM(sales))     AS total_sales,
       COUNT(*)              AS records,
       ROUND(AVG(sales), 2)  AS avg_sale,
       ROUND(AVG(Rating), 2) AS avg_rating
FROM   blinkit;

-- RESULT: 1201681 | 8523 | 140.99 | 3.97


-- =====================================================
-- STEP 6: QUESTION 1, WHAT IS SELLING?            (DQL)
-- =====================================================

SELECT item_type,
       ROUND(SUM(sales)) AS total
FROM   blinkit
GROUP BY item_type
ORDER BY total ASC
Limit 5;
-- RESULT: Fruits and Vegetables 178124 is first, Snack Foods 175434 is second
-- TELL THE MANAGER: these two bring in about 29% of all sales.
-- YOUR TURN: find the lowest seller. (Answer: Seafood, 9078)


-- =====================================================
-- STEP 7: QUESTION 2, WHICH CITY TIER, AND WHY?   (DQL)
-- =====================================================

SELECT city_tier,
       ROUND(SUM(sales))    AS total,
       COUNT(*)             AS records,
       ROUND(AVG(sales), 2) AS avg_sale
FROM   blinkit
GROUP BY city_tier
ORDER BY total DESC;

-- RESULT: Tier 3 has the biggest total: 472133
-- But avg_sale is almost the same everywhere: about 141.
-- ANSWER: Tier 3 has more sales records, not bigger spenders.


-- =====================================================
-- STEP 8: QUESTION 3, WHICH OUTLETS CROSSED 1 LAKH? (DQL)
-- =====================================================
-- This one gives an ERROR. Remove the two dashes in front and try it:

-- SELECT outlet, SUM(sales) FROM blinkit WHERE SUM(sales) > 100000 GROUP BY outlet;

-- WHY? WHERE checks rows BEFORE the buckets are made. No total exists yet.
-- HAVING checks the buckets AFTER they are made.

SELECT outlet,
       ROUND(SUM(sales)) AS total
FROM   blinkit
GROUP BY outlet
HAVING SUM(sales) > 100000
ORDER BY total DESC;

-- RESULT: 8 of the 10 outlets


/* RESUME LINE
   Grocery Sales Analysis | SQL
   Cleaned and analysed 8,523 sales records; merged 5 messy labels
   into 2 and found the top-selling categories.

   Save this file as project_2.sql */
