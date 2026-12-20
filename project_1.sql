/* =====================================================
   PROJECT 1: STUDENT RESULTS, FROM ZERO
   The principal says: "Exam results are on paper.
   Can you make me a database?"

   HOW TO RUN: select the lines of one step,
   then press Ctrl + Enter.
   ===================================================== */


-- =====================================================
-- STEP 1: BUILD THE TABLES                        (DDL)
-- =====================================================
-- One table for who the student is.

CREATE TABLE students (
  roll_no INTEGER PRIMARY KEY,   -- whole number, never repeats
  name    TEXT,                  -- words
  city    TEXT
);

-- One table for what they scored.

CREATE TABLE marks (
  roll_no INTEGER,               -- the link to students
  subject TEXT,
  marks   INTEGER
);

-- RESULT: two empty tables in the Database Structure tab.


-- =====================================================
-- STEP 2: FILL THEM WITH DATA                     (DML)
-- =====================================================
-- One bracket = one row. Words need single quotes. Numbers don't.

INSERT INTO students VALUES
  (1,  'Anu',    'Chennai'),
  (2,  'Bala',   'Madurai'),
  (3,  'Charan', 'Chennai'),
  (4,  'Divya',  'Trichy'),
  (5,  'Esha',   'Coimbatore'),
  (6,  'Farhan', 'Madurai'),
  (99, 'Test',   'Test');

INSERT INTO marks VALUES
  (1,'Maths',92), (1,'Science',88), (1,'English',79),
  (2,'Maths',45), (2,'Science',52), (2,'English',61),
  (3,'Maths',28), (3,'Science',64), (3,'English',55),
  (4,'Maths',81), (4,'Science',90), (4,'English',85),
  (5,'Maths',67), (5,'Science',73), (5,'English',94);

-- Look at your data. * means "all columns".

SELECT * FROM students;

-- RESULT: 7 rows


-- =====================================================
-- STEP 3: FIX MISTAKES                            (DML)
-- =====================================================
-- Bala's Maths paper was re-checked. 45 becomes 54.

UPDATE marks
SET    marks = 54
WHERE  roll_no = 2 AND subject = 'Maths';

-- Who is "Test"? Nobody. Remove that row.

DELETE FROM students
WHERE  roll_no = 99;

SELECT * FROM students;

-- RESULT: 6 rows
-- REMEMBER: no WHERE means EVERY row changes.


-- =====================================================
-- STEP 4: SAVE AND UNDO                           (TCL)
-- =====================================================
-- Press the WRITE CHANGES button now. That is COMMIT: keep my work.

-- Now a scary demo. Delete with no WHERE:

DELETE FROM students;
SELECT COUNT(*) AS students_left FROM students;

-- RESULT: 0. Everyone is gone!
-- Press the REVERT CHANGES button. That is ROLLBACK: undo.
-- Run the next line again.

SELECT COUNT(*) AS students_left FROM students;


-- RESULT: 6. Everyone is back.


-- =====================================================
-- STEP 5: ASK QUESTIONS WITH WHERE                (DQL)
-- =====================================================
-- Who is from Chennai?

SELECT name, city
FROM   students
WHERE  city = 'Chennai';

-- RESULT: Anu, Charan

-- Marks from 50 to 60

SELECT * FROM marks WHERE marks BETWEEN 50 AND 60;

-- RESULT: 3 rows

-- Names that start with A

SELECT * FROM students WHERE name LIKE 'A%';

-- RESULT: Anu

-- Students from a list of cities

SELECT * FROM students WHERE city IN ('Trichy', 'Madurai');

-- RESULT: Bala, Divya, Farhan

-- YOUR TURN: find every mark below 35. (Answer: roll_no 3, Maths, 28)


-- =====================================================
-- STEP 6: GROUP BY, SORT ROWS INTO BUCKETS        (DQL)
-- =====================================================
-- Which subject is the class weak in?
-- Each subject is one bucket. AVG and MAX work inside each bucket.

SELECT subject,
       ROUND(AVG(marks), 1) AS average,
       MAX(marks)           AS top_mark
FROM   marks
GROUP BY subject
ORDER BY average;

-- RESULT: Maths 64.4 | Science 73.4 | English 74.8
-- ANSWER: the class needs help in Maths.


-- =====================================================
-- STEP 7: JOIN, BRING TWO TABLES TOGETHER         (DQL)
-- =====================================================
-- The principal wants names, not roll numbers.
-- s and m are short names. ON says how the tables match.

SELECT s.name,
       SUM(m.marks) AS total
FROM   students s
JOIN   marks m ON m.roll_no = s.roll_no
GROUP BY s.name
ORDER BY total DESC;

-- RESULT: Anu 259 | Divya 256 | Esha 234 | Bala 167 | Charan 147


-- =====================================================
-- STEP 8: WHERE DID FARHAN GO?                    (DQL)
-- =====================================================
-- 6 students, but the report shows 5. Farhan was absent, so he has no marks.
-- LEFT JOIN keeps every student, even with no match.

SELECT s.name,
       SUM(m.marks) AS total
FROM   students s
LEFT JOIN marks m ON m.roll_no = s.roll_no
GROUP BY s.name
ORDER BY total DESC;

-- RESULT: 6 rows. Farhan's total is NULL. NULL means "nothing here", not zero.


/* RESUME LINE
   Student Results Database | SQL
   Built a 2-table database from scratch; used JOIN and GROUP BY
   to create a ranked report for the class.

   Press WRITE CHANGES. Save this file as project_1.sql */
