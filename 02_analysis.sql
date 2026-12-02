-- Analysis

-- 1. Overall placement rate
SELECT COUNT(*) AS students,
       SUM(status = 'Placed') AS placed,
       ROUND(100 * SUM(status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM placements;

-- 2. Placement rate by specialisation
SELECT a.specialisation,
       COUNT(*) AS students,
       SUM(p.status = 'Placed') AS placed,
       ROUND(100 * SUM(p.status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM academics a
JOIN placements p ON a.sl_no = p.sl_no
GROUP BY a.specialisation;

-- 3. Placement rate by gender
SELECT s.gender,
       COUNT(*) AS students,
       SUM(p.status = 'Placed') AS placed,
       ROUND(100 * SUM(p.status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM students s
JOIN placements p ON s.sl_no = p.sl_no
GROUP BY s.gender;

-- 4. Placement rate by work experience
SELECT s.workex,
       COUNT(*) AS students,
       SUM(p.status = 'Placed') AS placed,
       ROUND(100 * SUM(p.status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM students s
JOIN placements p ON s.sl_no = p.sl_no
GROUP BY s.workex;

-- 5. Salary by specialisation (placed students only)
SELECT a.specialisation,
       COUNT(p.salary) AS placed_students,
       ROUND(AVG(p.salary)) AS avg_salary,
       MIN(p.salary) AS min_salary,
       MAX(p.salary) AS max_salary
FROM academics a
JOIN placements p ON a.sl_no = p.sl_no
WHERE p.status = 'Placed'
GROUP BY a.specialisation;

-- 6. Placement rate by MBA percentage band
SELECT CASE WHEN a.mba_p >= 70 THEN '70 and above'
            WHEN a.mba_p >= 60 THEN '60 to 69.9'
            ELSE 'Below 60' END AS mba_band,
       COUNT(*) AS students,
       ROUND(100 * SUM(p.status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM academics a
JOIN placements p ON a.sl_no = p.sl_no
GROUP BY mba_band
ORDER BY mba_band;

-- 7. Placement rate by degree type
SELECT a.degree_t,
       COUNT(*) AS students,
       ROUND(100 * SUM(p.status = 'Placed') / COUNT(*), 1) AS placement_rate_pct
FROM academics a
JOIN placements p ON a.sl_no = p.sl_no
GROUP BY a.degree_t;

-- 8. Does work experience affect salary?
SELECT s.workex,
       COUNT(p.salary) AS placed_students,
       ROUND(AVG(p.salary)) AS avg_salary
FROM students s
JOIN placements p ON s.sl_no = p.sl_no
WHERE p.status = 'Placed'
GROUP BY s.workex;

-- 9. Top 10 earners and their profiles
SELECT s.sl_no, s.gender, s.workex, a.specialisation, a.mba_p, a.degree_t, p.salary
FROM students s
JOIN academics a ON s.sl_no = a.sl_no
JOIN placements p ON s.sl_no = p.sl_no
WHERE p.status = 'Placed'
ORDER BY p.salary DESC
LIMIT 10;

-- 10. Rank students by salary within each specialisation
SELECT sl_no, specialisation, salary,
       RANK() OVER (PARTITION BY specialisation ORDER BY salary DESC) AS salary_rank
FROM (
  SELECT a.sl_no, a.specialisation, p.salary
  FROM academics a
  JOIN placements p ON a.sl_no = p.sl_no
  WHERE p.status = 'Placed'
) t;


SELECT s.sl_no, s.gender, s.workex,
       a.ssc_p, a.hsc_p, a.hsc_s, a.degree_p, a.degree_t, a.etest_p, a.mba_p, a.specialisation,
       p.status, p.salary
FROM students s
JOIN academics a ON s.sl_no = a.sl_no
JOIN placements p ON s.sl_no = p.sl_no;