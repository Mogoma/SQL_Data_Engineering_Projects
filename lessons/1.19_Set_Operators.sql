--UNION (Returns unique values)
SELECT
  UNNEST([1,1,1,2])
UNION
SELECT
  UNNEST([1,1,3]);

--UNION ALL(Returns all values)
SELECT
  UNNEST([1,1,1,2])
UNION ALL
SELECT
  UNNEST([1,1,3]);

--INTERSECT (Returns rows common to A and B duplicates removed)

SELECT
  UNNEST([1,1,1,2])
INTERSECT
SELECT
  UNNEST([1,1,3]);

--INTERSECT ALL (Returns rows common to A and B duplicates preserved)

SELECT
  UNNEST([1,1,1,2])
INTERSECT ALL
SELECT
  UNNEST([1,1,3]);

--EXCEPT (return rows in A but not in B, duplicates removed)

SELECT
  UNNEST([1,1,1,2])
EXCEPT
SELECT
  UNNEST([1,1,3]);

--EXCEPT ALL(return rows in A minus rows in B, duplicates removed one for one)

SELECT
  UNNEST([1,1,1,2])
EXCEPT ALL
SELECT
  UNNEST([1,1,3]);

--Real World Example
--Comparing 2023 and 2024 job postings

--2023 Table
CREATE TEMP TABLE jobs_2023 AS
SELECT
  *
EXCLUDE(job_id, job_posted_date)
FROM
  job_postings_fact
WHERE
  EXTRACT(
    YEAR
    FROM
      job_posted_date
  ) = 2023;

SELECT
  *
FROM
  jobs_2023;

--2924 Table
CREATE TEMP TABLE jobs_2024 AS
SELECT
  *
EXCLUDE(job_id, job_posted_date)
FROM
  job_postings_fact
WHERE
  EXTRACT(
    YEAR
    FROM
      job_posted_date
  ) = 2024;

SELECT
  *
FROM
  jobs_2024;




--1. Which unique job postings appeared in either 2023 or 2024?
SELECT
  *
FROM
  jobs_2023
UNION
SELECT
  *
FROM
  jobs_2024;

SELECT
  'jobs_2023' AS table_name
  , COUNT(*) AS record_count
FROM
  jobs_2023
UNION
SELECT
  'jobs_2024' AS table_name
  , COUNT(*)
FROM
  jobs_2024;
-- 2. Which job postings appeared across both years, counting duplicates?

SELECT
  *
FROM
  jobs_2023
UNION ALL
SELECT
  *
FROM
  jobs_2024;
--3. Which job postings appeared in both 2023 and 2024?

SELECT
  *
FROM
  jobs_2023
INTERSECT
SELECT
  *
FROM
  jobs_2024;
--4. Which job postings appeared in both years, preserving duplicate counts?

SELECT
  *
FROM
  jobs_2023
INTERSECT ALL
SELECT
  *
FROM
  jobs_2024;
--5. Which job postings appeared in 2023 but not in 2024?

SELECT
  *
FROM
  jobs_2023
EXCEPT
SELECT
  *
FROM
  jobs_2024;
--6. Which job postings appeared more times in 2023 than in 2024, one for one?

SELECT
  *
FROM
  jobs_2023
EXCEPT ALL
SELECT
  *
FROM
  jobs_2024;