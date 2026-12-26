/*
Question: What are the top paying data engineering jobs?
- Identify the top 10 highest paying Data Engineering roles that are available remotely.
- Focus on jobs with specified salaries (NO NULLS).
- Why? What are the top paying opportunities for data engineers, 
offering insights and all this stuff.
*/

SELECT j.job_id,
j.job_title,
c.name as company_name,
j.job_location,
j.job_schedule_type,
j.salary_year_avg,
j.job_posted_date
FROM job_postings_fact as j
LEFT JOIN company_dim as c
ON j.company_id = c.company_id
WHERE job_title ILIKE '%data% %engineer%' 
AND salary_year_avg IS NOT NULL
AND job_location = 'Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10;
