/*
   Question: What are the most in-demand skills for data engineers?
   - Join job postings to inner join table similar to query 2
   - Identify the top 10 in-demand skills for data engineers
   - Focus on remote job postings
   - Why? Retrieves the top 10 skills with the highest demand in the remote job market,
   providing insights into the most valuable skills for data engineers seeking remote work
   */

SELECT
  sd.skills
  , ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary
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
HAVING
  COUNT(jpf.*) > 100
ORDER BY
  median_salary DESC
LIMIT
  25;

/*
   1. Pay and demand pull in opposite directions.
   The highest-paying skills tend to have modest demand, while the most in-demand skills pay solidly but not at the top.
   
   Rust: highest median ($210K) with only 232 postings.
   Airflow: by far has the most demand (9,996 postings) at $150K.
   
   2. Rust is the premium niche.
   It leads by about $26K over the next skill. Low demand plus high pay suggests scarce talent and specialized roles.
   
   3. The best balance of pay and demand is Terraform, Go, and Kubernetes.
   
   Terraform: $184K with 3,248 postings.
   Golang: $184K with 912 postings.
   Kubernetes: $150.5K with 4,202 postings, second-highest demand overall.
   
   Terraform stands out because it ties for the second-highest salary while having more than three times Go’s demand.
   
   4. Infrastructure and cloud skills dominate.
   Terraform, Kubernetes, Airflow, Ansible, VMware, and Bitbucket all appear. Strong demand for DevOps and platform tooling is the clearest theme.
   
   5. Language choice matters for pay.
   Systems and backend languages (Rust, Go, Spring/Java) sit at the top. Python frameworks (FastAPI, Django) land mid-range at about $155-157K, and TypeScript, Ruby, and Node cluster around $150K.
   
   6. A few surprises.
   
   GDPR ($169.6K, 582 postings) ranks high, which hints at well-paid compliance and privacy-focused roles.
   Zoom ($168K) pays well but has the lowest demand (127), so it’s likely a small or odd sample.
   Neo4j and GraphQL command premiums ($170K and $167.5K) despite modest demand.
   
   7. The pay range is fairly narrow.
   Everything falls between about $147K and $210K, and most skills sit within $150-185K. Beyond the top few, the pay gap between skills is small.
   
   │   skills   │ median_salary │ demand_count │
   │  varchar   │    double     │    int64     │
   ├────────────┼───────────────┼──────────────┤
   │ rust       │      210000.0 │          232 │
   │ golang     │      184000.0 │          912 │
   │ terraform  │      184000.0 │         3248 │
   │ spring     │      175500.0 │          364 │
   │ neo4j      │      170000.0 │          277 │
   │ gdpr       │      169616.0 │          582 │
   │ zoom       │      168438.0 │          127 │
   │ graphql    │      167500.0 │          445 │
   │ mongo      │      162250.0 │          265 │
   │ fastapi    │      157500.0 │          204 │
   │ bitbucket  │      155000.0 │          478 │
   │ django     │      155000.0 │          265 │
   │ crystal    │      154224.0 │          129 │
   │ atlassian  │      151500.0 │          249 │
   │ c          │      151500.0 │          444 │
   │ typescript │      151000.0 │          388 │
   │ kubernetes │      150500.0 │         4202 │
   │ ruby       │      150000.0 │          736 │
   │ airflow    │      150000.0 │         9996 │
   │ css        │      150000.0 │          262 │
   │ node       │      150000.0 │          179 │
   │ redis      │      149000.0 │          605 │
   │ vmware     │      148798.0 │          136 │
   │ ansible    │      148798.0 │          475 │
   │ jupyter    │      147500.0 │          400 │
   └────────────┴───────────────┴──────────────┘
   */