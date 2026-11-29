-- Simple period retention from a user activity table.
-- Required schema: user_activity(user_id, activity_date).
-- Choose a consistent definition (e.g. active on day 7 after signup) before use.
SELECT
    c.signup_month,
    COUNT(DISTINCT c.user_id) AS cohort_size,
    COUNT(DISTINCT a.user_id) AS users_active_in_followup_period,
    ROUND(
      100.0 * COUNT(DISTINCT a.user_id) / NULLIF(COUNT(DISTINCT c.user_id), 0),
      2
    ) AS followup_retention_pct
FROM customer_cohorts c
LEFT JOIN user_activity a
  ON a.user_id = c.user_id
 AND a.activity_date >= c.followup_start
 AND a.activity_date < c.followup_end
GROUP BY c.signup_month
ORDER BY c.signup_month;
