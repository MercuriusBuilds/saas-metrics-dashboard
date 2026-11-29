# Synthetic Dataset Guide

All CSVs in this directory are generated sample data for portfolio demonstration. They are not derived from Qafie, Gameium, Vagaro, or any employer/customer system.

## Files
- `customers.csv`: 200 synthetic customer records.
- `subscriptions.csv`: synthetic subscription records with plan, monthly amount, and status.
- `monthly_revenue_movements.csv`: synthetic monthly revenue movement inputs for retention calculations.

## Suggested import
Import each CSV into a SQL database using the filename as the table name (without `.csv`). The SQL examples use MySQL-style syntax. Some queries reference additional event or snapshot tables; those schemas are described in the query comments and can be created as extensions.

## Limitations
The generated dates and sample rows are illustrative and not designed to represent a statistically valid business sample. Do not present the resulting calculations as real company performance.
