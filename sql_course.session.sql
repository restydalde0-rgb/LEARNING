CREATE TABLE job_applied(
    job_applied_id INT,
    job_applied_date DATE,
    job_name VARCHAR(50),
    job_applied_status VARCHAR(50)
);

INSERT INTO job_applied(
    job_applied_id, job_applied_date, job_name, job_applied_status 
)
VALUES
    (1, '2024-06-20', 'Data Analyst', 'Failed'), 
    (2, '2024-06-21', 'Data Scientist', 'Failed'),
    (3, '2024-06-22', 'Data Science Senior', 'Passed');

ALTER TABLE job_applied
RENAME COLUMN contact_person TO contact
ADD contact_person VARCHAR;

UPDATE job_applied
SET contact_person = 'Resty Dalde'
WHERE job_applied_id = 1;

UPDATE job_applied
SET contact_person = 'Azalea Riziel'
WHERE job_applied_id = 3;

UPDATE job_applied
SET contact_person = 'Leanna'
WHERE job_applied_id = 2;

ALTER TABLE job_applied
ALTER COLUMN contact TYPE TEXT

SELECT *
FROM job_postings_fact
LIMIT 10;

SELECT
        COUNT(*),
        EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS month
        
FROM job_postings_fact
WHERE  EXTRACT(YEAR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') = '2023'

GROUP BY month 
ORDER BY month DESC;

SELECT 
        job.job_title_short,
        job.job_health_insurance,
        company.name

FROM job_postings_fact AS job
LEFT JOIN company_dim AS company ON job.company_id = company.company_id
WHERE 
job.job_health_insurance = TRUE AND
EXTRACT(YEAR FROM job_posted_date) = '2023' AND 
EXTRACT(QUARTER FROM job_posted_date) = 2


CREATE TABLE january AS
WITH january AS (SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 1)

SELECT *
FROM january

CREATE TABLE febuary AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE march AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;



SELECT
        job_title_short,
        CASE 
            WHEN salary_year_avg >= 300000  then 'high'
            WHEN salary_year_avg >= 100000 then 'standard'
            ELSE 'low'
        END AS desire_salary,
        salary_year_avg
FROM job_postings_fact
WHERE job_title_short LIKE '%Data Analyst%' AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC;

SELECT name AS company
FROM company_dim
WHERE  company_id IN (

SELECT company_id
FROM job_postings_fact
WHERE job_health_insurance = TRUE)




WITH resty AS (
    SELECT 
        job_postings_fact.company_id,
        job_title_short,
        AVG(salary_year_avg) AS salary
    FROM job_postings_fact
    GROUP BY job_postings_fact.company_id, job_title_short
    HAVING AVG(salary_year_avg) IS NOT NULL   
)

SELECT 
        name,
        resty.job_title_short,
        resty.salary
FROM company_dim
INNER JOIN resty ON company_dim.company_id = resty.company_id


SELECT *
FROM company_dim

SELECT *
FROM job_postings_fact

WITH resty AS(
SELECT 
        skill_id,
        skills,
        type
FROM skills_dim)


SELECT 
    COUNT(*) AS number_of_jobs,
    resty
FROM skills_job_dim
INNER JOIN resty ON skills_job_dim.skill_id = resty.skill_id
GROUP BY resty
ORDER BY number_of_jobs DESC
LIMIT 5;

SELECT 
    skills_dim.skills,
    top_skills.number_of_jobs
FROM (
    SELECT 
        skill_id,
        COUNT(*) AS number_of_jobs
    FROM skills_job_dim
    GROUP BY skill_id
    ORDER BY number_of_jobs DESC
    LIMIT 5
) AS top_skills
INNER JOIN skills_dim 
    ON top_skills.skill_id = skills_dim.skill_id
ORDER BY top_skills.number_of_jobs DESC;


WITH category AS(
    SELECT
        COUNT(job_id) AS number_of_job_posting,
        company_id
    FROM job_postings_fact
    GROUP BY job_postings_fact.company_id

)

SELECT 
        company_dim.name,
        number_of_job_posting,
        CASE 
        WHEN category.number_of_job_posting <10 THEN 'Small'
        WHEN category.number_of_job_posting BETWEEN 10 AND 50 THEN 'Medium'
        WHEN category.number_of_job_posting > 50 THEN 'Large'
        ELSE 'Nothing'
        END AS status_range
        
FROM company_dim
INNER JOIN category ON company_dim.company_id = category.company_id




SELECT 
        company_dim.name,
        number_of_job_posting,
        CASE 
        WHEN category.number_of_job_posting <10 THEN 'Small'
        WHEN category.number_of_job_posting BETWEEN 10 AND 50 THEN 'Medium'
        WHEN category.number_of_job_posting > 50 THEN 'Large'
        ELSE 'Nothing'
        END AS status_range
        
FROM company_dim
INNER JOIN (
        SELECT
            COUNT(job_id) number_of_job_posting,
            company_id
        FROM job_postings_fact
        GROUP BY company_id

)AS category
ON company_dim.company_id = category.company_id



SELECT 
FROM(
        SELECT *
        FROM january

        UNION ALL

        SELECT *
        FROM febuary

        UNION ALL

        SELECT *
        FROM march
) AS DataAnalyst