-- =====================================================
-- Q11. Which job roles offer the highest average salary?
-- =====================================================

SELECT
search_role,
ROUND(AVG(average_salary),2) AS avg_salary
FROM jobs
GROUP BY search_role
ORDER BY avg_salary DESC;


-- =====================================================
-- Q12. Which locations have the highest number of job postings?
-- =====================================================

SELECT
l.location,
COUNT(*) AS jobs_posted
FROM jobs j
JOIN locations l
ON j.location_id=l.location_id
GROUP BY l.location
ORDER BY jobs_posted DESC;


-- =====================================================
-- Q13. Which job categories are most in demand?
-- =====================================================

SELECT
c.category,
COUNT(*) AS total_jobs
FROM jobs j
JOIN categories c
ON j.category_id=c.category_id
GROUP BY c.category
ORDER BY total_jobs DESC;


-- =====================================================
-- Q14. What is the highest salary offered for each job role?
-- =====================================================

SELECT
search_role,
MAX(salary_max) AS highest_salary
FROM jobs
GROUP BY search_role;


-- =====================================================
-- Q15. What is the lowest salary offered for each job role?
-- =====================================================

SELECT
search_role,
MIN(salary_min) AS lowest_salary
FROM jobs
GROUP BY search_role;


-- =====================================================
-- Q16. What is the average salary by contract type?
-- =====================================================

SELECT
contract_type,
ROUND(AVG(average_salary),2) AS average_salary
FROM jobs
GROUP BY contract_type;


-- =====================================================
-- Q17. Which companies have posted at least 5 jobs?
-- =====================================================

SELECT
company_id,
COUNT(*) AS jobs_posted
FROM jobs
GROUP BY company_id
HAVING COUNT(*)>=5;


-- =====================================================
-- Q18. Which locations have at least 20 job postings?
-- =====================================================

SELECT
location_id,
COUNT(*) AS jobs_posted
FROM jobs
GROUP BY location_id
HAVING COUNT(*)>=20;


-- =====================================================
-- Q19. How many jobs were posted each month?
-- =====================================================

SELECT
MONTH(posted_date) AS month,
COUNT(*) AS jobs_posted
FROM jobs
GROUP BY MONTH(posted_date)
ORDER BY month;


-- =====================================================
-- Q20. How many jobs were posted each year?
-- =====================================================

SELECT
YEAR(posted_date) AS year,
COUNT(*) AS jobs_posted
FROM jobs
GROUP BY YEAR(posted_date);