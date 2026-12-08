SELECT
  job_posted_date
  , job_posted_date: :DATE AS date
  , job_posted_date: :TIME AS time
  , job_posted_date: :TIMESTAMP AS timestamp
  , job_posted_date: :TIMESTAMPTZ AS timestampz
FROM
  job_postings_fact
limit
  10;

--Extract
SELECT
  job_posted_date
  , EXTRACT(
    YEAR
    FROM
      job_posted_date
  ) AS job_posted_year
  , EXTRACT(
    MONTH
    FROM
      job_posted_date
  ) AS job_posted_month
  , EXTRACT(
    DAY
    FROM
      job_posted_date
  ) AS job_posted_day
FROM
  job_postings_fact
LIMIT
  10;

--Aggregating to get jobs posted per month for 'Data Engineer'

SELECT
  EXTRACT(
    YEAR
    FROM
      job_posted_date
  ) AS job_posted_year
  , EXTRACT(
    MONTH
    FROM
      job_posted_date
  ) AS job_posted_month
  , COUNT(job_id) AS job_count
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
GROUP BY
  EXTRACT(
    YEAR
    FROM
      job_posted_date
  )
  , EXTRACT(
    MONTH
    FROM
      job_posted_date
  )
ORDER BY
  EXTRACT(
    YEAR
    FROM
      job_posted_date
  )
  , EXTRACT(
    MONTH
    FROM
      job_posted_date
  );

-- DATE_TRUNC

SELECT
  job_posted_date
  , DATE_TRUNC('year', job_posted_date) AS truncated_year
  , DATE_TRUNC('quarter', job_posted_date) AS truncated_quarter
  , DATE_TRUNC('month', job_posted_date) AS truncated_month
  , DATE_TRUNC('week', job_posted_date) AS truncated_week
  , DATE_TRUNC('day', job_posted_date) AS truncated_day
  , DATE_TRUNC('hour', job_posted_date) AS truncated_hour
FROM
  job_postings_fact
ORDER BY
  RANDOM()
LIMIT
  10;

--use DATE_TRUNC for our previuos example
SELECT
  DATE_TRUNC('month', job_posted_date) AS job_posted_month
  , COUNT(job_id) AS job_count
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
GROUP BY
  DATE_TRUNC('month', job_posted_date)
ORDER BY
  job_posted_month;

--filter by year
SELECT
  DATE_TRUNC('month', job_posted_date) AS job_posted_month
  , COUNT(job_id) AS job_count
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
  AND EXTRACT(
    YEAR
    FROM
      job_posted_date
  ) = 2024
GROUP BY
  DATE_TRUNC('month', job_posted_date)
ORDER BY
  job_posted_month;

--AT TIME ZONE

SELECT
  '2026-01-01 00:00:00+00': :TIMESTAMPTZ AT TIME ZONE 'EAT';

SELECT
  job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EAT'
FROM
  job_postings_fact
LIMIT
  10;

SELECT
  job_title_short
  , job_location
  , job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
FROM
  job_postings_fact
WHERE
  job_location LIKE 'New York, NY';

--which hour were the jobs mostly posted
SELECT
  EXTRACT(
    HOUR
    FROM
      job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
  ) AS job_posted_hour
  , COUNT(job_id)
FROM
  job_postings_fact
WHERE
  job_location LIKE 'New York, NY'
GROUP BY
  EXTRACT(
    HOUR
    FROM
      job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
  )
ORDER BY
  job_posted_hour;