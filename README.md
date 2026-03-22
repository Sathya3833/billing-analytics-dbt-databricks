# Billing Analytics dbt Databricks Project

## Overview
This project simulates a billing + analytics data engineering workflow using dbt and Databricks.

## Layers
- bronze: raw seed data
- silver: cleaned and joined models
- gold: business-ready marts
- snapshots: customer history tracking

## Main models
- dim_customers
- dim_products
- fct_orders
- fct_order_items

## Commands
```bash
python -m venv .venv
.\.venv\Scripts\Activate,ps1
pip install dbt-databricks

dbt deps
dbt seed
dbt build
dbt snapshot
dbt docs generate

## GitHub steps
1. Create a new empty repo in your GitHub.
2. Open terminal in project root.
3. Run:
```bash
git init
git add .
git commit -m "Initial Databricks dbt capstone project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/billing-analytics-dbt-databricks.git
git push -u origin main