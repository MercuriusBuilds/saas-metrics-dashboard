-- MRR by plan from synthetic subscriptions.csv imported into a SQL table.
SELECT
    plan,
    COUNT(DISTINCT customer_id) AS active_customers,
    SUM(monthly_amount_usd) AS mrr_usd
FROM subscriptions
WHERE status = 'active'
GROUP BY plan
ORDER BY mrr_usd DESC;

-- Total MRR and annualized ARR.
SELECT
    SUM(monthly_amount_usd) AS mrr_usd,
    SUM(monthly_amount_usd) * 12 AS arr_usd
FROM subscriptions
WHERE status = 'active';
