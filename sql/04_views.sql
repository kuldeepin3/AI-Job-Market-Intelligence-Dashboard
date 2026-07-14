-- =====================================================
-- Q41. Create a view for Top Hiring Companies.
-- =====================================================

CREATE VIEW vw_top_hiring_companies AS

SELECT

company_id,

COUNT(*) jobs_posted

FROM jobs

GROUP BY company_id;



-- =====================================================
-- Q42. Create a view for Average Salary by Role.
-- =====================================================

CREATE VIEW vw_salary_by_role AS

SELECT

search_role,

ROUND(AVG(average_salary),2) average_salary

FROM jobs

GROUP BY search_role;



-- =====================================================
-- Q43. Create a view for Contract Type Distribution.
-- =====================================================

CREATE VIEW vw_contract_distribution AS

SELECT

contract_type,

COUNT(*) total_jobs

FROM jobs

GROUP BY contract_type;



-- =====================================================
-- Q44. Create a view for Skill Demand.
-- =====================================================

CREATE VIEW vw_skill_demand AS

SELECT

s.skill_name,

COUNT(*) demand

FROM job_skills js

JOIN skills s

ON js.skill_id=s.skill_id

GROUP BY s.skill_name;



-- =====================================================
-- Q45. Create a view for Jobs by Location.
-- =====================================================

CREATE VIEW vw_jobs_by_location AS

SELECT

l.location,

COUNT(*) jobs_posted

FROM jobs j

JOIN locations l

ON j.location_id=l.location_id

GROUP BY l.location;