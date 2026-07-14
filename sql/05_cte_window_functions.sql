-- =====================================================
-- Q36. Rank all jobs based on salary.
-- =====================================================

SELECT
title,
average_salary,

RANK() OVER(
ORDER BY average_salary DESC
) salary_rank

FROM jobs;



-- =====================================================
-- Q37. Assign row numbers based on salary.
-- =====================================================

SELECT
title,
average_salary,

ROW_NUMBER() OVER(
ORDER BY average_salary DESC
) row_num

FROM jobs;



-- =====================================================
-- Q38. Find the Top 10 highest-paying jobs using CTE.
-- =====================================================

WITH RankedJobs AS

(

SELECT
title,
average_salary,

RANK() OVER(
ORDER BY average_salary DESC
) salary_rank

FROM jobs

)

SELECT *

FROM RankedJobs

WHERE salary_rank<=10;



-- =====================================================
-- Q39. Calculate average salary within each role.
-- =====================================================

SELECT
search_role,
average_salary,

AVG(average_salary)

OVER(

PARTITION BY search_role

) role_average

FROM jobs;



-- =====================================================
-- Q40. Rank companies by number of jobs posted.
-- =====================================================

WITH CompanyJobs AS

(

SELECT
company_id,
COUNT(*) jobs_posted

FROM jobs

GROUP BY company_id

)

SELECT

company_id,

jobs_posted,

RANK()

OVER(

ORDER BY jobs_posted DESC

) ranking

FROM CompanyJobs;