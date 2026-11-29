-- NRR and GRR using a starting customer cohort's revenue movements.
-- Required columns: month, starting_mrr, expansion_mrr, contraction_mrr, churned_mrr.
SELECT
    month,
    starting_mrr,
    expansion_mrr,
    contraction_mrr,
    churned_mrr,
    ROUND(
      100.0 * (starting_mrr + expansion_mrr - contraction_mrr - churned_mrr)
      / NULLIF(starting_mrr, 0), 2
    ) AS nrr_pct,
    ROUND(
      100.0 * (starting_mrr - contraction_mrr - churned_mrr)
      / NULLIF(starting_mrr, 0), 2
    ) AS grr_pct
FROM monthly_revenue_movements
ORDER BY month;
