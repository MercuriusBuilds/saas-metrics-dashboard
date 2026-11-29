# SaaS Metrics Dashboard — Portfolio Project

A practical SaaS analytics project demonstrating how product managers connect user behaviour, retention, and recurring revenue to product decisions.

**Domain inspiration:** SaaS collaboration platform experience at Gameium and booking/scheduling SaaS experience at Vagaro.  
**Dataset:** Synthetic and generated for this portfolio.  
**Purpose:** Demonstration and learning; not actual company data.

## Business questions

- How does recurring revenue change over time?
- Which customer cohorts retain best?
- What is the activation rate?
- Where does churn occur?
- Which segments contribute most to MRR?
- How does expansion revenue affect NRR?

## Metrics

- MRR and ARR
- ARPA
- Activation rate
- DAU / MAU
- Logo churn
- Revenue churn
- GRR and NRR
- Cohort retention
- Trial-to-paid conversion

## Repository structure

- `data/` synthetic CSV datasets
- `sql/` SQL calculations
- `analysis/` interpretation and product insights
- `recommendations/` prioritised product actions

## Metric definitions

**MRR:** Sum of normalized monthly recurring subscription value for active subscriptions.

**ARR:** MRR × 12, assuming recurring revenue is representative and annualized.

**Activation rate:** Activated eligible users divided by eligible new users for the same cohort and measurement window.

**Logo churn:** Customers lost during a period divided by customers at the beginning of that period.

**GRR:** (Starting MRR − churned MRR − contraction MRR) / Starting MRR.

**NRR:** (Starting MRR − churned MRR − contraction MRR + expansion MRR) / Starting MRR.

## Important analytical caution

Always define the eligible population, observation window, and event definitions before comparing metrics. NRR is cohort-based on the starting customer base; new customer revenue is excluded.
