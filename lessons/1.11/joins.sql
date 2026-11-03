--LEFT JOIN
SELECT
  jpf.*
  , cd.*
FROM
  job_postings_fact AS jpf
  LEFT JOIN company_dim AS cd
ON jpf.company_id = cd.company_id
LIMIT
  10;

SELECT
  jpf.job_id
  , jpf.job_title_short
  , cd.company_id
  , cd.name AS company_name
  , jpf.job_location
FROM
  job_postings_fact AS jpf
  LEFT JOIN company_dim AS cd
ON jpf.company_id = cd.company_id
LIMIT
  10;
--RIGHT JOIN
SELECT
  jpf.job_id
  , jpf.job_title_short
  , cd.company_id
  , cd.name AS company_name
  , jpf.job_location
FROM
  job_postings_fact AS jpf
  RIGHT JOIN company_dim AS cd
ON jpf.company_id = cd.company_id
LIMIT
  10;

--INNER JOIN
SELECT
  jpf.job_id
  , jpf.job_title_short
  , cd.company_id
  , cd.name AS company_name
  , jpf.job_location
FROM
  job_postings_fact AS jpf
  INNER JOIN company_dim AS cd
ON jpf.company_id = cd.company_id
LIMIT
  10;

--FULL OUTER JOIN
SELECT
  jpf.job_id
  , jpf.job_title_short
  , cd.company_id
  , cd.name AS company_name
  , jpf.job_location
FROM
  job_postings_fact AS jpf
  FULL OUTER JOIN company_dim AS cd
ON jpf.company_id = cd.company_id;

--we want to get skills for each job post
SELECT
  *
FROM
  skills_job_dim
LIMIT
  10;

SELECT
  *
FROM
  skills_dim
LIMIT
  10;

--connect all the tables we need
SELECT
  jpf.job_id
  , jpf.job_title_short
  , sjd.skill_id
, --sd.skills
FROM
  job_postings_fact AS jpf
  LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LIMIT
  10;

SELECT
  jpf.job_id
  , jpf.job_title_short
  , sjd.skill_id
  , sd.skills
FROM
  job_postings_fact AS jpf
  LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
LIMIT
  10;

--Only job postings with associated skills to appear
SELECT
  jpf.job_id
  , jpf.job_title_short
  , sjd.skill_id
  , sd.skills
FROM
  job_postings_fact AS jpf
  INNER JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id;