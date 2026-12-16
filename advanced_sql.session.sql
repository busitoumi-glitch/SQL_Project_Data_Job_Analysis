SELECT job_posted_date 
FROM job_postings_fact
LIMIT 10;

SELECT '2023-01-01'::DATE;

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time
FROM 
    job_postings_fact
LIMIT 5;


SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT(MONTH FROM job_posted_date) AS Month,
    EXTRACT(DAY FROM job_posted_date) AS Day,
    EXTRACT(YEAR FROM job_posted_date) AS Year
FROM 
    job_postings_fact
LIMIT 5;

SELECT 
    COUNT(job_id) AS job_count,
    EXTRACT(MONTH FROM job_posted_date) AS Month
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Scientist'
GROUP BY 
    Month
order by 
    job_count DESC 
; 



CREATE TABLE january_jobs AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 1;

CREATE TABLE february_jobs AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE march_jobs AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

SELECT * FROM january_jobs;



SELECT
    COUNT(job_id) AS number_of_jobs,
    CASE
        WHEN job_location = 'New York, NY' THEN 'JOB IS LOCAL'
        WHEN job_location = 'Anywhere' THEN 'REMOTE JOB'
        ELSE 'ONSITE JOB'
    END AS location_category
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY 
    location_category
;

SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
) AS january_jobs;

WITH january_jobs AS (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
)
SELECT *
FROM january_jobs;


SELECT 
    job_postings_fact.company_id,
    job_postings_fact.job_no_degree_mention,
    company_dim.name
FROM
    job_postings_fact
    INNER JOIN company_dim
    ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_postings_fact.job_no_degree_mention = TRUE
;

SELECT 
    company_id,
    name AS company_name
FROM
    company_dim
WHERE company_id IN (
    SELECT 
        company_id
    FROM
        job_postings_fact
    WHERE
        job_no_degree_mention = TRUE
    ORDER BY
        company_id
)
;


SELECT 
    company_id,
    job_no_degree_mention
FROM
    job_postings_fact
WHERE
    job_no_degree_mention = TRUE
    ORDER BY
        company_id
;


WITH company_job_count AS (
    
    SELECT 
        company_id,
        COUNT(*) AS total_jobs
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)
      
SELECT company_dim.name AS company_name,
       company_job_count.total_jobs
FROM company_dim
LEFT JOIN company_job_count
ON company_dim.company_id = company_job_count.company_id
ORDER BY company_job_count.total_jobs DESC;



WITH remote_jobs_skills AS (
SELECT
    skill_id,
    COUNT(*) AS skill_count
FROM
    skills_job_dim AS skills_to_job
INNER JOIN job_postings_fact AS job_postings
ON skills_to_job.job_id = job_postings.job_id
WHERE job_postings.job_work_from_home = TRUE AND 
      job_postings.job_title_short = 'Data Analyst'
GROUP BY skill_id
)

SELECT 
    skill.skill_id,
    skills AS skill_name,
    skill_count
FROM remote_jobs_skills
INNER JOIN skills_dim AS skill ON remote_jobs_skills.skill_id = skill.skill_id
ORDER BY skill_count DESC
LIMIT 5
;    


SELECT *
FROM january_jobs;

SELECT *
FROM february_jobs;

SELECT *
FROM march_jobs;

SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION ALL

SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs

UNION ALL

SELECT 
    job_title_short,
    company_id,
    job_location
FROM
    march_jobs

SELECT job_title_short,
       job_location,
       job_via,
       job_posted_date::DATE,
       salary_year_avg
FROM (
    SELECT *
    FROM january_jobs

    UNION ALL

    SELECT *
    FROM february_jobs

    UNION ALL

    SELECT *
    FROM march_jobs
) AS quarter1_job_postings
WHERE salary_year_avg > 70000 and
      job_title_short = 'Data Analyst'
ORDER BY salary_year_avg DESC
;