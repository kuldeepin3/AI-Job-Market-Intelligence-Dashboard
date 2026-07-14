-- =====================================================
-- Q21. Display every job posting along with its company name.
-- =====================================================

SELECT
    j.id,
    j.title,
    c.company
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id;



-- =====================================================
-- Q22. Display every job along with its location.
-- =====================================================

SELECT
    j.id,
    j.title,
    l.location
FROM jobs j
JOIN locations l
ON j.location_id = l.location_id;



-- =====================================================
-- Q23. Display every job along with its category.
-- =====================================================

SELECT
    j.id,
    j.title,
    cat.category
FROM jobs j
JOIN categories cat
ON j.category_id = cat.category_id;



-- =====================================================
-- Q24. Display job title, company name and location together.
-- =====================================================

SELECT
    j.title,
    c.company,
    l.location
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
JOIN locations l
ON j.location_id = l.location_id;



-- =====================================================
-- Q25. Which skills are required for each job posting?
-- =====================================================

SELECT
    j.title,
    s.skill_name
FROM jobs j
JOIN job_skills js
ON j.id = js.job_id
JOIN skills s
ON js.skill_id = s.skill_id;



-- =====================================================
-- Q26. Which companies are hiring for Machine Learning roles?
-- =====================================================

SELECT
    DISTINCT c.company,
    j.search_role
FROM jobs j
JOIN companies c
ON j.company_id = c.company_id
WHERE j.search_role='Machine Learning Engineer';



-- =====================================================
-- Q27. Display the average salary offered by each company.
-- =====================================================

SELECT
    c.company,
    ROUND(AVG(j.average_salary),2) AS average_salary
FROM jobs j
JOIN companies c
ON j.company_id=c.company_id
GROUP BY c.company
ORDER BY average_salary DESC;



-- =====================================================
-- Q28. Which companies are offering jobs in each location?
-- =====================================================

SELECT
    c.company,
    l.location
FROM jobs j
JOIN companies c
ON j.company_id=c.company_id
JOIN locations l
ON j.location_id=l.location_id
ORDER BY l.location;



-- =====================================================
-- Q29. Top 10 companies offering the highest average salary.
-- =====================================================

SELECT
    c.company,
    ROUND(AVG(j.average_salary),2) avg_salary
FROM jobs j
JOIN companies c
ON j.company_id=c.company_id
GROUP BY c.company
HAVING COUNT(*)>=3
ORDER BY avg_salary DESC
LIMIT 10;



-- =====================================================
-- Q30. Which skills are most demanded across all jobs?
-- =====================================================

SELECT
    s.skill_name,
    COUNT(*) AS demand
FROM job_skills js
JOIN skills s
ON js.skill_id=s.skill_id
GROUP BY s.skill_name
ORDER BY demand DESC;



-- =====================================================
-- Q31. Find jobs offering above-average salaries.
-- =====================================================

SELECT *
FROM jobs
WHERE average_salary >
(
SELECT AVG(average_salary)
FROM jobs
);



-- =====================================================
-- Q32. Find companies whose average salary is above the market average.
-- =====================================================

SELECT
    c.company,
    ROUND(AVG(j.average_salary),2) avg_salary
FROM jobs j
JOIN companies c
ON j.company_id=c.company_id
GROUP BY c.company
HAVING AVG(j.average_salary)>
(
SELECT AVG(average_salary)
FROM jobs
);



-- =====================================================
-- Q33. Categorize salaries into High, Medium and Low.
-- =====================================================

SELECT
title,
average_salary,

CASE

WHEN average_salary>=100000 THEN 'High'

WHEN average_salary>=60000 THEN 'Medium'

ELSE 'Low'

END Salary_Level

FROM jobs;



-- =====================================================
-- Q34. Find permanent jobs only.
-- =====================================================

SELECT *
FROM jobs
WHERE contract_type='permanent';



-- =====================================================
-- Q35. Find jobs without a specified contract type.
-- =====================================================

SELECT *
FROM jobs
WHERE contract_type IS NULL;