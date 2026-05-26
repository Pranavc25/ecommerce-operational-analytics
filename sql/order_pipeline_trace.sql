
-- order_pipeline_trace.sql
-- Creates an order-level analytical table for delivery impact analysis.
-- Dataset: Brazilian Olist E-commerce Public Dataset

CREATE OR REPLACE TABLE order_pipeline_trace AS
WITH orders AS (
    SELECT
        order_id,
        customer_id,
        order_status,
        CAST(order_purchase_timestamp AS TIMESTAMP) AS order_purchase_timestamp,
        CAST(order_approved_at AS TIMESTAMP) AS order_approved_at,
        CAST(order_delivered_carrier_date AS TIMESTAMP) AS order_delivered_carrier_date,
        CAST(order_delivered_customer_date AS TIMESTAMP) AS order_delivered_customer_date,
        CAST(order_estimated_delivery_date AS TIMESTAMP) AS order_estimated_delivery_date
    FROM read_csv_auto('../data/raw/olist_orders_dataset.csv')
),

reviews AS (
    SELECT
        order_id,
        review_score
    FROM read_csv_auto('../data/raw/olist_order_reviews_dataset.csv')
),

customers AS (
    SELECT
        customer_id,
        customer_unique_id,
        customer_city,
        customer_state
    FROM read_csv_auto('../data/raw/olist_customers_dataset.csv')
),

joined AS (
    SELECT
        o.order_id,
        o.customer_id,
        c.customer_unique_id,
        c.customer_city,
        c.customer_state,
        o.order_status,
        o.order_purchase_timestamp,
        o.order_approved_at,
        o.order_delivered_carrier_date,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date,
        r.review_score,

        DATE_DIFF(
            'day',
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        ) AS delivery_days,

        DATE_DIFF(
            'day',
            o.order_purchase_timestamp,
            o.order_estimated_delivery_date
        ) AS estimated_delivery_days,

        DATE_DIFF(
            'day',
            o.order_estimated_delivery_date,
            o.order_delivered_customer_date
        ) AS delivery_delay_days,

        CASE
            WHEN o.order_delivered_customer_date IS NULL THEN NULL
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1
            ELSE 0
        END AS late_delivery_flag,

        CASE
            WHEN o.order_delivered_customer_date IS NULL THEN 'Missing delivery date'
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
            ELSE 'On-time / early'
        END AS delivery_status

    FROM orders o
    LEFT JOIN reviews r
        ON o.order_id = r.order_id
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
)

SELECT *
FROM joined;
