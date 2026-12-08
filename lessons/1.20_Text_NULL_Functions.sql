--LENGTH & COUNT
SELECT
  LENGTH('SQL');
SELECT
  CHAR_LENGTH('SQL');

--Case Conversion UPPER, LOWER
SELECT
  LOWER('SQL');

SELECT
  UPPER('Sql');

--Substring/Extraction good for extracting something at the beginning or right of our text

SELECT
  RIGHT('SQL', 2);

SELECT
  LEFT('SQL', 2);

SELECT
  SUBSTRING('SQL', 2, 1);

--Concatenation
SELECT
  CONCAT('SQL', '-', 'Functions');

SELECT
  'SQL' || '-' || 'Functions';

--Trimming TRIM - trims whitespace on the left or right of a statement, LTRIM, RTRIM
SELECT
  'SQL' || '-' || '   Functions';

SELECT
  'SQL' || '-' || TRIM('   Functions');

--Replacement REPLACE, REGEXP_REPLACE

SELECT
  REPLACE('SQL', 'Q', '_');

SELECT
  REGEXP_REPLACE('godotieno@gmail.com', '^.*(@)', '\1');

--Final example
WITH title_lower AS (
  SELECT
    job_title
    , LOWER(TRIM(job_title)) AS job_title_clean
  FROM
    job_postings_fact
)
SELECT
  job_title
  , CASE
    WHEN
      job_title_clean LIKE '%data%'
      AND job_title_clean LIKE '%analyst%'
    THEN 'Data Analyst'
    WHEN
      job_title_clean LIKE '%data%'
      AND job_title_clean LIKE '%engineer%'
    THEN 'Data Engineer'
    WHEN
      job_title_clean LIKE '%data%'
      AND job_title_clean LIKE '%scientist%'
    THEN 'Data Scientist'
    ELSE 'Other'
  END AS job_title_category
FROM
  title_lower
ORDER BY
  RANDOM()
LIMIT
  20;

--NULL Functions NULLIF COALESCE
SELECT
  NULLIF(10, 10);

SELECT
  NULLIF(10, 20);

SELECT
  salary_year_avg
  , salary_hour_avg
FROM
  job_postings_fact
WHERE
  salary_hour_avg IS NOT NULL
  OR salary_year_avg IS NOT NULL
LIMIT
  10;

SELECT
  NULLIF(salary_year_avg, 0)
  , NULLIF(salary_hour_avg, 0)
FROM
  job_postings_fact
WHERE
  salary_hour_avg IS NOT NULL
  OR salary_year_avg IS NOT NULL
ORDER BY
  salary_year_avg
LIMIT
  10;

--COALESCE returns the first non-NULL value from list of expressions etc

SELECT
  COALESCE(O, 1, 2, 3);
SELECT
  COALESCE(NULL, 1, 2, 3);
SELECT
  COALESCE(NULL, NULL, 2, 3);

SELECT
  salary_year_avg
  , salary_hour_avg
  , COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
  job_postings_fact
WHERE
  salary_hour_avg IS NOT NULL
  OR salary_year_avg IS NOT NULL
LIMIT
  10;

--final example

SELECT
  job_title_short
  , salary_year_avg
  , salary_hour_avg
  , COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary
  , CASE
    WHEN
      COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL
    THEN 'Missing'
    WHEN
      COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75000
    THEN 'Low'
    WHEN
      COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150000
    THEN 'Medium'
    ELSE 'High'
  END AS salary_bucket
FROM
  job_postings_fact
ORDER BY
  standardized_salary DESC;