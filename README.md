# E-commerce Operational Analytics & A/B-style Delivery Impact Analysis

## Project Overview

This project analyzes how delivery performance is associated with customer review scores in an e-commerce marketplace.

Using the Brazilian Olist E-commerce Public Dataset, this polished v1.0 builds a lightweight analytical pipeline with DuckDB, SQL, pandas, scipy, and matplotlib. The main goal is to compare customer review scores between orders delivered on time and orders delivered late.

The project focuses on operational analytics and experimentation-style business analysis rather than machine learning.

This is an A/B-style observational comparison, not a randomized A/B test.

---

## Business Question

How does late delivery affect customer review score in an e-commerce marketplace?

---

## Why This Matters

Delivery reliability is one of the most important operational factors affecting customer experience in online marketplaces.

Late deliveries can negatively affect:

- Customer satisfaction
- Repeat purchase behavior
- Marketplace trust
- Seller reputation
- Operational efficiency

This project investigates whether delivery delays are associated with lower customer review scores using real-world marketplace order data.

---

## Dataset

Dataset used:

Brazilian E-Commerce Public Dataset by Olist

Required files:

- olist_orders_dataset.csv
- olist_order_reviews_dataset.csv
- olist_customers_dataset.csv

The raw dataset is not included in this repository.

Place the CSV files inside:

data/raw/

---

## Project Structure

ecommerce-delivery-impact-analysis/
¦
+-- README.md
+-- requirements.txt
+-- .gitignore
¦
+-- data/
¦   +-- raw/
¦
+-- notebooks/
¦   +-- 01_pipeline_trace.ipynb
¦
+-- sql/
¦   +-- order_pipeline_trace.sql
¦
+-- outputs/
¦   +-- tables/
¦   +-- figures/

---

## Tools Used

- Python
- DuckDB
- SQL
- pandas
- scipy
- matplotlib
- Jupyter Notebook

---

## Current Features

The current polished v1.0 includes:

- Loading Olist CSV data using DuckDB
- SQL-based order-level analytical pipeline
- Delivery delay feature engineering
- Late delivery classification
- Review score comparison by delivery status
- Mann-Whitney U statistical comparison
- Customer state-level operational analysis
- Summary table generation
- Visualization of delivery and review patterns
- Business-focused findings and limitations

---

## Analytical Table

The SQL pipeline creates an order-level analytical table containing:

- order_id
- customer_id
- customer_city
- customer_state
- order_status
- order_purchase_timestamp
- order_delivered_customer_date
- order_estimated_delivery_date
- review_score
- delivery_days
- estimated_delivery_days
- delivery_delay_days
- late_delivery_flag
- delivery_status

---

## Delivery Status Logic

Orders are classified as:

- On-time / early
- Late
- Missing delivery date

A delivery is marked as late when:

actual customer delivery date > estimated delivery date

---

## Key Findings

### Delivery Status Comparison

| Delivery Status | Number of Orders | Avg Review Score | Median Review Score | Low Review Share (%) |
|---|---:|---:|---:|---:|
| On-time / early | 88,653 | 4.29 | 5.0 | 9.23 |
| Late | 7,700 | 2.57 | 2.0 | 54.03 |

### Main Observations

- On-time / early deliveries had a significantly higher average review score than late deliveries.
- Late deliveries were associated with a much higher share of low reviews, defined as review scores of 1 or 2.
- More than half of late deliveries received low review scores.
- The Mann-Whitney U test indicates that the review score distributions differ between late and on-time deliveries.
- These findings suggest a strong association between delivery reliability and customer satisfaction.

---

## Regional Delivery Performance Analysis

The project also compares delivery performance across customer states.

### Top States by Late Delivery Rate

| State | Orders | Late Delivery Rate (%) | Avg Review Score | Low Review Share (%) | Avg Delivery Delay Days |
|---|---:|---:|---:|---:|---:|
| MA | 716 | 19.13 | 3.84 | 19.83 | -9.72 |
| CE | 1,276 | 15.28 | 3.94 | 17.32 | -10.87 |
| BA | 3,246 | 13.77 | 3.93 | 17.01 | -10.89 |
| RJ | 12,281 | 13.30 | 3.96 | 18.36 | -11.81 |
| ES | 1,978 | 11.88 | 4.08 | 13.75 | -10.69 |
| PA | 939 | 11.82 | 3.91 | 18.00 | -14.18 |
| MS | 710 | 11.55 | 4.17 | 13.10 | -11.02 |
| PB | 513 | 10.72 | 4.08 | 14.81 | -13.46 |
| PE | 1,590 | 10.57 | 4.09 | 14.72 | -13.42 |
| SC | 3,533 | 9.65 | 4.13 | 13.05 | -11.55 |

The regional analysis suggests that delivery reliability varies across locations, potentially reflecting logistics complexity, infrastructure differences, or operational bottlenecks.

Note: Negative average delivery delay days indicate that, on average, deliveries arrived before the estimated delivery date. A higher late delivery rate still shows that a meaningful share of orders in those states exceeded the promised delivery estimate.

---

## Statistical Testing

The project uses the Mann-Whitney U test to compare review score distributions between:

- On-time / early deliveries
- Late deliveries

A non-parametric test was chosen because review scores are ordinal values from 1 to 5.

The statistical test supports the observed difference in review score distributions between late and on-time / early delivery groups.

---

## Generated Outputs

### Tables

Generated summary tables are saved in:

outputs/tables/

Examples:

- delivery_status_review_summary.csv
- delivery_delay_statistics.csv
- review_score_distribution_by_delivery_status.csv
- state_delivery_performance_summary.csv
- statistical_test_review_scores.csv

### Figures

Generated plots are saved in:

outputs/figures/

Examples:

- avg_review_score_by_delivery_status.png
- low_review_share_by_delivery_status.png
- review_score_distribution_by_delivery_status.png
- top_10_states_by_late_delivery_rate.png

---

## How to Run

Create and activate a virtual environment:

python -m venv .venv

On Windows:

.venv\Scripts\activate

If PowerShell blocks activation, run:

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

Then activate again:

.venv\Scripts\activate

Install dependencies:

pip install -r requirements.txt

Start Jupyter:

jupyter notebook

Open:

notebooks/01_pipeline_trace.ipynb

Run all notebook cells.

---

## Requirements

- duckdb
- pandas
- matplotlib
- jupyter
- ipykernel
- scipy

---

## Limitations

This project is designed as a lightweight operational analytics case study.

Current limitations:

- The analysis is observational and does not prove causality.
- Late delivery may be correlated with other factors such as product type, seller performance, region, or logistics complexity.
- The current version compares delivery groups directly and does not yet control for confounding variables.
- Review score is treated as an ordinal satisfaction signal from 1 to 5.
- The dataset reflects the Olist marketplace context and may not generalize to all e-commerce platforms.

---

## Roadmap / Future Extensions

This polished v1.0 focuses on building a reliable analytical foundation before adding heavier modeling, dashboarding, orchestration, or causal inference components.

Planned future extensions include:

1. Machine learning model to predict low-review or late-delivery risk
2. Streamlit dashboard for interactive business exploration
3. Seller-level delivery performance and optimization analysis
4. Product category-level review and delivery impact analysis
5. More structured A/B testing framework for experimentation-style reporting
6. Advanced causal inference methods for deeper impact estimation
7. Propensity score matching to reduce bias in observational comparisons
8. dbt-based SQL transformation layer
9. Airflow-based workflow orchestration
10. Dockerized project environment for reproducibility

---

## Project Status

Polished v1.0 completed.

This version establishes a lightweight but extensible operational analytics foundation using SQL, DuckDB, Python, statistical comparison techniques, and business-focused interpretation.
