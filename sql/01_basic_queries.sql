-- =====================================================
-- Q1. How many job postings are available in the dataset?
-- =====================================================

SELECT COUNT(*) AS total_jobs
FROM jobs;


-- =====================================================
-- Q2. How many unique companies are hiring?
-- =====================================================

SELECT COUNT(DISTINCT company_id) AS total_companies
FROM jobs;


-- =====================================================
-- Q3. How many unique locations have job postings?
-- =====================================================

SELECT COUNT(DISTINCT location_id) AS total_locations
FROM jobs;


-- =====================================================
-- Q4. What is the average salary offered across all jobs?
-- =====================================================

SELECT ROUND(AVG(average_salary),2) AS average_salary
FROM jobs;


-- =====================================================
-- Q5. What is the highest salary offered?
-- =====================================================

SELECT MAX(salary_max) AS highest_salary
FROM jobs;


-- =====================================================
-- Q6. What is the lowest salary offered?
-- =====================================================

SELECT MIN(salary_min) AS lowest_salary
FROM jobs;


-- =====================================================
-- Q7. Which job roles have the highest number of openings?
-- =====================================================

SELECT
search_role,
COUNT(*) AS total_jobs
FROM jobs
GROUP BY search_role
ORDER BY total_jobs DESC;


-- =====================================================
-- Q8. What types of contracts are most commonly offered?
-- =====================================================

SELECT
contract_type,
COUNT(*) AS total_jobs
FROM jobs
GROUP BY contract_type
ORDER BY total_jobs DESC;


-- =====================================================
-- Q9. What work schedules are most commonly offered?
-- =====================================================

SELECT
contract_time,
COUNT(*) AS total_jobs
FROM jobs
GROUP BY contract_time
ORDER BY total_jobs DESC;


-- =====================================================
-- Q10. Which companies have posted the highest number of jobs?
-- =====================================================

SELECT
c.company,
COUNT(*) AS jobs_posted
FROM jobs j
JOIN companies c
ON j.company_id=c.company_id
GROUP BY c.company
ORDER BY jobs_posted DESC
LIMIT 10;