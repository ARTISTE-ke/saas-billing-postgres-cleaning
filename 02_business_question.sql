-- QUESTION 1: Master Customer Directory (VP of Operations)
-- Build a clean, deduplicated customer directory with standardized IDs, proper title-cased names,
-- valid lowercase emails, standardized country codes (US, KE, UK), and a true DATE column for signup_date.
SELECT *
FROM stg_customers
ORDER BY customer_id;


-- QUESTION 2: True Active Monthly Recurring Revenue (Finance Director)
-- True active MRR broken down by standardized plan_tier (Basic, Pro, Enterprise).
SELECT
    plan_tier,
    SUM(monthly_rate) AS active_mrr,
    COUNT(sub_id) AS sub_count
FROM stg_subscriptions
WHERE status = 'ACTIVE'
GROUP BY plan_tier
ORDER BY CASE plan_tier
    WHEN 'Basic' THEN 1
    WHEN 'Pro' THEN 2
    WHEN 'Enterprise' THEN 3
    ELSE 4
END;

-- QUESTION 3: Net Collected Cash vs. Refunds by Country (Head of Billing)
-- Total gross succeeded payments, total refunded amounts (as positive numbers),
-- and net collected revenue per standardized country.
SELECT country,
       COALESCE(SUM(amount_paid) FILTER (
	    WHERE payment_status = 'SUCCEEDED'), 0) AS total_payments,
	   COALESCE(SUM(ABS(amount_paid)) FILTER (
	    WHERE payment_status = 'REFUNDED'), 0) AS total_refunds,
	   (COALESCE(SUM(amount_paid) FILTER (WHERE payment_status = 'SUCCEEDED'), 0) -
	     COALESCE(SUM(ABS(amount_paid)) FILTER (WHERE payment_status = 'REFUNDED'), 0)) AS net_revenue
FROM stg_payments
GROUP BY country

-- QUESTION 4: Subscription Revenue Leakage Audit (Revenue Operations)
-- Active, valid subscriptions with zero succeeded payments recorded
-- or where total net paid is less than one month of their subscription rate.
WITH paid_customers AS (
    SELECT
        s.sub_id,
        s.customer_id,
        s.monthly_rate,
        COALESCE(SUM(p.amount_paid) FILTER (WHERE p.payment_status = 'SUCCEEDED'), 0) -
        COALESCE(SUM(ABS(p.amount_paid)) FILTER (WHERE p.payment_status = 'REFUNDED'), 0) AS net_payment,
        COUNT(p.sub_id) FILTER (WHERE p.payment_status = 'SUCCEEDED') AS payment_count
    FROM stg_subscriptions s
    LEFT JOIN stg_payments p
        ON s.sub_id = p.sub_id
    WHERE s.status = 'ACTIVE'
    GROUP BY
        s.sub_id,
        s.customer_id,
        s.monthly_rate
)
SELECT
    p.customer_id,
    c.full_name,
    p.sub_id,
    p.monthly_rate,
    p.net_payment AS total_net_paid
FROM paid_customers p
INNER JOIN stg_customers c
    ON p.customer_id = c.customer_id
WHERE p.payment_count = 0
   OR p.net_payment < p.monthly_rate
ORDER BY p.customer_id, p.sub_id;

-- QUESTION 5: Clean Staging View Pipeline (Data Engineering Lead)
-- Analytics-ready customer fact table joining clean customers, subscriptions, and payments
-- showing first/latest successful payment dates, successful payment count, and lifetime net value.
SELECT
    c.customer_id,
    c.full_name,
    MIN(p.payment_date) FILTER (WHERE p.payment_status = 'SUCCEEDED') AS first_payment_date,
    MAX(p.payment_date) FILTER (WHERE p.payment_status = 'SUCCEEDED') AS recent_payment_date,
    COUNT(p.amount_paid) FILTER (WHERE p.payment_status = 'SUCCEEDED') AS payment_count,
    COALESCE(SUM(p.amount_paid) FILTER (WHERE p.payment_status = 'SUCCEEDED'), 0) -
    COALESCE(SUM(ABS(p.amount_paid)) FILTER (WHERE p.payment_status = 'REFUNDED'), 0) AS lifetime_net_value
FROM stg_customers c
LEFT JOIN stg_subscriptions s
    ON c.customer_id = s.customer_id
LEFT JOIN stg_payments p
    ON s.sub_id = p.sub_id
GROUP BY
    c.customer_id,
    c.full_name
ORDER BY
    lifetime_net_value DESC,
    c.customer_id;
