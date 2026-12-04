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

