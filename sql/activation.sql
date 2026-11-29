-- Activation rate by signup month.
-- Assumes activated=1 means the user completed the agreed activation event
-- within the agreed activation window. Define that event before using the metric.
SELECT
    DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
    COUNT(*) AS eligible_signups,
    SUM(activated) AS activated_users,
    ROUND(100.0 * SUM(activated) / NULLIF(COUNT(*), 0), 2) AS activation_rate_pct
FROM customers
GROUP BY DATE_FORMAT(signup_date, '%Y-%m')
ORDER BY signup_month;
