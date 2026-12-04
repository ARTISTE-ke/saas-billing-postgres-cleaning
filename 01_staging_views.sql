CREATE OR REPLACE VIEW stg_customers AS
WITH formatted_cte AS (
    SELECT
        UPPER(TRIM(customer_id)) AS customer_id,
        INITCAP(REGEXP_REPLACE(TRIM(full_name), '\s+', ' ', 'g')) AS full_name,
        CASE
            WHEN LOWER(TRIM(email)) ~ '^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$'
            THEN LOWER(TRIM(email))
            ELSE NULL
        END AS email,
        CASE
            WHEN LOWER(TRIM(country)) IN ('u.s.a.', 'usa', 'united states') THEN 'US'
            WHEN LOWER(TRIM(country)) IN ('ke', 'kenya') THEN 'KE'
            WHEN LOWER(TRIM(country)) IN ('united kingdom', 'uk') THEN 'UK'
            ELSE 'UNKNOWN'
        END AS country,
        CASE
            WHEN TRIM(signup_date) ~ '^\d{4}-\d{2}-\d{2}$' THEN TO_DATE(TRIM(signup_date), 'YYYY-MM-DD')
            WHEN TRIM(signup_date) ~ '^\d{1,2}-\d{2}-\d{4}$' THEN TO_DATE(TRIM(signup_date), 'DD-MM-YYYY')
            WHEN TRIM(signup_date) ~ '^[A-Za-z]{3} \d{1,2}, \d{4}$' THEN TO_DATE(TRIM(signup_date), 'Mon DD, YYYY')
            WHEN TRIM(signup_date) ~ '^\d{4}/\d{2}/\d{2}$' THEN TO_DATE(TRIM(signup_date), 'YYYY/MM/DD')
            WHEN TRIM(signup_date) ~ '^\d{1,2}/\d{1,2}/\d{4}$' THEN TO_DATE(TRIM(signup_date), 'DD/MM/YYYY')
            ELSE NULL
        END AS signup_date
    FROM raw_customers
    WHERE customer_id IS NOT NULL
      AND TRIM(customer_id) <> ''
      AND LOWER(TRIM(customer_id)) <> 'customer_id'
      AND full_name IS NOT NULL
      AND TRIM(full_name) <> ''
),
ranked_cte AS (
    SELECT
        customer_id,
        full_name,
        email,
        country,
        signup_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY signup_date ASC NULLS LAST
        ) AS ranking
    FROM formatted_cte
)
SELECT
    customer_id,
    full_name,
    email,
    country,
    signup_date
FROM ranked_cte
WHERE ranking = 1
;


CREATE OR REPLACE VIEW stg_subscriptions AS 
WITH clean_cte AS
(
SELECT UPPER(TRIM(sub_id)) AS sub_id,
       UPPER(TRIM(customer_id)) AS customer_id,
	   INITCAP(TRIM(plan_tier)) AS plan_tier,
	   CASE 
	    WHEN REGEXP_REPLACE(monthly_rate, '[^0-9.-]', '', 'g') ~ 
		 '^-?\d+(\.\d+)?$' THEN REGEXP_REPLACE(
		 monthly_rate, '[^0-9.-]', '', 'g')::NUMERIC 
		 ELSE NULL END AS monthly_rate,
	   UPPER(TRIM(status)) AS status,
	   CASE
	    WHEN TRIM(start_date) ~ '^\d{4}-\d{1,2}-\d{1,2}$' 
		THEN TO_DATE(TRIM(start_date), 'YYYY-MM-DD') 
		ELSE NULL END AS start_date,
	  CASE
	   WHEN TRIM(end_date) ~ '^\d{4}-\d{1,2}-\d{1,2}$' 
	   THEN TO_DATE(TRIM(end_date), 'YYYY-MM-DD')
	   ELSE NULL END AS end_date 
FROM raw_subscriptions 
),
ranked_cte AS
(
SELECT *,
       ROW_NUMBER() OVER (
	    PARTITION BY sub_id ORDER BY 
		start_date ASC NULLS LAST, monthly_rate DESC NULLS LAST) AS ranked
FROM clean_cte
),
final_cte AS 
(
SELECT sub_id, 
       customer_id,
	   plan_tier,
	   monthly_rate,
	   status,
	   start_date,
	   end_date
FROM ranked_cte
WHERE ranked = 1
AND monthly_rate >= 0
)
SELECT f.sub_id,
       f.customer_id,
	   f.plan_tier,
	   f.monthly_rate,
	   f.status,
	   f.start_date,
	   f.end_date
FROM final_cte f
INNER JOIN stg_customers c
 ON f.customer_id = c.customer_id

/*
SELECT *
FROM raw_subscriptions
ORDER BY customer_id
;
SELECT *
FROM stg_customers
;
SELECT REGEXP_REPLACE(
        REGEXP_REPLACE(TRIM(end_date), 
		'\d', '9', 'g'), '[A-Za-z]', 'A', 'g') AS end_date,
		COUNT(*) AS date_count,
		MIN(end_date) AS end_date
FROM raw_subscriptions
GROUP BY 1 */
;

