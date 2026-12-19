SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id 
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
      job_title_short = 'Data Analyst' 
      AND salary_year_avg IS NOT NULL
      AND job_work_from_home = TRUE
GROUP BY 
    skills
ORDER BY 
    avg_salary DESC
LIMIT 25
;

/*
### 💰 Top-Paying Skills for Data Analysts – Key Insights
The analysis of the top 25 highest-paying Data Analyst skills reveals several interesting trends in the job market:
- **Big Data Technologies:** PySpark ranks first with an average salary of $208,172, followed by Databricks at $141,907. This highlights the value of large-scale data processing and distributed computing.
- **Programming & Data Science:** Skills such as Pandas ($151,821), NumPy ($143,513), and Scikit-learn ($125,781) demonstrate the importance of Python programming, data manipulation, and machine learning.
- **Cloud & Infrastructure:** Technologies such as Couchbase ($160,515), Kubernetes ($132,500), GCP ($122,500), and PostgreSQL ($123,879) suggest that knowledge of cloud platforms, databases, and infrastructure is valuable.
- **Software Engineering:** Bitbucket ($189,155), GitLab ($154,500), and Jenkins ($125,436) highlight the importance of version control, automation, and collaboration tools.
- **AI & Machine Learning:** Watson ($160,515), DataRobot ($155,486), and Scikit-learn ($125,781) indicate growing relevance of AI and predictive analytics technologies.
**Conclusion:**
The highest-paying Data Analyst positions increasingly reward a combination of analytical, programming, and engineering skills. While SQL and Python remain important foundations, expertise in big data technologies, cloud infrastructure, and machine learning can provide access to more technically advanced and potentially higher-paying opportunities.
*Note: Average salaries represent job postings mentioning each skill and do not establish a causal relationship between a particular skill and salary. Results may also be influenced by differences in job titles, seniority, and sample size.*

[
  {
    "skills": "pyspark",
    "avg_salary": "208172.25"
  },
  {
    "skills": "bitbucket",
    "avg_salary": "189154.50"
  },
  {
    "skills": "couchbase",
    "avg_salary": "160515.00"
  },
  {
    "skills": "watson",
    "avg_salary": "160515.00"
  },
  {
    "skills": "datarobot",
    "avg_salary": "155485.50"
  },
  {
    "skills": "gitlab",
    "avg_salary": "154500.00"
  },
  {
    "skills": "swift",
    "avg_salary": "153750.00"
  },
  {
    "skills": "jupyter",
    "avg_salary": "152776.50"
  },
  {
    "skills": "pandas",
    "avg_salary": "151821.33"
  },
  {
    "skills": "elasticsearch",
    "avg_salary": "145000.00"
  },
  {
    "skills": "golang",
    "avg_salary": "145000.00"
  },
  {
    "skills": "numpy",
    "avg_salary": "143512.50"
  },
  {
    "skills": "databricks",
    "avg_salary": "141906.60"
  },
  {
    "skills": "linux",
    "avg_salary": "136507.50"
  },
  {
    "skills": "kubernetes",
    "avg_salary": "132500.00"
  },
  {
    "skills": "atlassian",
    "avg_salary": "131161.80"
  },
  {
    "skills": "twilio",
    "avg_salary": "127000.00"
  },
  {
    "skills": "airflow",
    "avg_salary": "126103.00"
  },
  {
    "skills": "scikit-learn",
    "avg_salary": "125781.25"
  },
  {
    "skills": "jenkins",
    "avg_salary": "125436.33"
  },
  {
    "skills": "notion",
    "avg_salary": "125000.00"
  },
  {
    "skills": "scala",
    "avg_salary": "124903.00"
  },
  {
    "skills": "postgresql",
    "avg_salary": "123878.75"
  },
  {
    "skills": "gcp",
    "avg_salary": "122500.00"
  },
  {
    "skills": "microstrategy",
    "avg_salary": "121619.25"
  }
]
*/