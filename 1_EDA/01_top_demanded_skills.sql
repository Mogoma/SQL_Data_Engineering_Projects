/*
   Question: what are the most in-demand skills for data engineers?
   - Identify the top 10 in-demand skills for data engineers
   - Focus on remote postings
   - Why? Retrieves the top 10 skills with the highest demand in the remote job market. providing insights into the most valuable skills for data engineers seeking remote wwork
   */

SELECT
  sd.skills
  , COUNT(jpf.*) AS demand_count
FROM
  job_postings_fact AS jpf
  INNER JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE
  jpf.job_title_short = 'Data Engineer'
  AND jpf.job_work_from_home = True
GROUP BY
  sd.skills
ORDER BY
  demand_count DESC
LIMIT
  10;

/*
   SQL and Python are the most in-demand skills for data engineers, with 29,221 and 28,776 job postings, respectively, nearly double the next in-demand skills. This highlights the importance of data querying, manipulation, and automation in data engineering.
   
   Cloud platforms are also highly in-demand, with AWS (17,823) and Azure (14,143) leading, followed by GCP (6,446). Apache Spark (12,799) and Airflow (9,996) demonstrate the demand for big data processing and workflow orchestration tools. Snowflake and Databricks also feature prominently, reflecting the importance of modern data platforms and growing demand.
   
   Data engineers prioritizing SQL, Python, cloud computing, big data technologies, and workflow orchestration would align their skills with current job market demand.
   ┌────────────┬──────────────┐
   │   skills   │ demand_count │
   │  varchar   │    int64     │
   ├────────────┼──────────────┤
   │ sql        │        29221 │
   │ python     │        28776 │
   │ aws        │        17823 │
   │ azure      │        14143 │
   │ spark      │        12799 │
   │ airflow    │         9996 │
   │ snowflake  │         8639 │
   │ databricks │         8183 │
   │ java       │         7267 │
   │ gcp        │         6446 │
   └────────────┴──────────────┘
   */