-- Dune SQL: Compute 7d/30d retention from new-users result
WITH base AS (
  SELECT user, first_day, day, (day - first_day) AS d
  FROM (
    -- Replace below with the result of dune_new_users.sql or materialize it
    SELECT * FROM my_schema.new_users_temp
  ) t
)
, flags AS (
  SELECT 
    user, first_day,
    MAX(CASE WHEN d BETWEEN INTERVAL '1 day' AND INTERVAL '7 days' THEN 1 ELSE 0 END) AS r7,
    MAX(CASE WHEN d BETWEEN INTERVAL '1 day' AND INTERVAL '30 days' THEN 1 ELSE 0 END) AS r30
  FROM base
  GROUP BY 1,2
)
SELECT 
  first_day,
  COUNT(*) AS cohort_size,
  SUM(r7)::float/COUNT(*) AS retention_7d,
  SUM(r30)::float/COUNT(*) AS retention_30d
FROM flags
GROUP BY 1
ORDER BY 1;
