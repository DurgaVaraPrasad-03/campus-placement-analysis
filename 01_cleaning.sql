-- Step 1: Create the database
CREATE DATABASE campus_placement;
USE campus_placement;

-- Step 2: Import the CSV into a raw table
SELECT COUNT(*) FROM campus_raw;   -- expect about 215
DESCRIBE campus_raw;
select * from campus_raw;

-- Step 3: Split the data into three tables
CREATE TABLE students (
  sl_no INT PRIMARY KEY,
  gender VARCHAR(5),
  workex VARCHAR(5)
);
INSERT INTO students SELECT sl_no, gender, workex FROM campus_raw;

CREATE TABLE academics (
  sl_no INT PRIMARY KEY,
  ssc_p DECIMAL(5,2), hsc_p DECIMAL(5,2), hsc_s VARCHAR(20),
  degree_p DECIMAL(5,2), degree_t VARCHAR(20), etest_p DECIMAL(5,2),
  mba_p DECIMAL(5,2), specialisation VARCHAR(20),
  FOREIGN KEY (sl_no) REFERENCES students(sl_no)
);
INSERT INTO academics
SELECT sl_no, ssc_p, hsc_p, hsc_s, degree_p, degree_t, etest_p, mba_p, specialisation
FROM campus_raw;

CREATE TABLE placements (
  sl_no INT PRIMARY KEY,
  status VARCHAR(15),
  salary DECIMAL(12,2),
  FOREIGN KEY (sl_no) REFERENCES students(sl_no)
);
INSERT INTO placements
SELECT sl_no, status, NULLIF(salary, '') FROM campus_raw;

-- Step 4: Check the cleaning
SELECT status, COUNT(*) AS students, COUNT(salary) AS with_salary
FROM placements GROUP BY status;

SELECT sl_no, COUNT(*) FROM campus_raw GROUP BY sl_no HAVING COUNT(*) > 1;
SELECT DISTINCT specialisation FROM academics;
