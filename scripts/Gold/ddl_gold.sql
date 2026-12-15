/*
===============================================================================
DDL Script: Create Gold Views (Star Schema)
===============================================================================
Script Purpose:
    Creates business-ready Dimension and Fact views in the 'gold' schema 
    for analytical reporting and Business Intelligence.
    
    Each view joins and enriches cleansed data from the 'silver' layer to 
    produce a clean Star Schema model.

Usage:
    - Query these views directly for dashboards, financial analysis, and reporting.
===============================================================================
*/

USE EcommerceDWH;
GO

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_customers AS
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix AS zip_code,
    customer_city AS city,
    customer_state AS state
FROM silver.customers;
GO

-- =============================================================================
-- Create Dimension: gold.dim_products
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_products AS
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id) AS product_key,
    product_id,
    product_category_name AS category_name
FROM silver.products;
GO

-- =============================================================================
-- Create Fact: gold.fact_sales
-- =============================================================================
CREATE OR ALTER VIEW gold.fact_sales AS
SELECT
    oi.order_id,
    oi.order_item_id,
    dc.customer_key,
    dp.product_key,
    o.order_status,
    o.order_purchase_timestamp AS order_date,
    o.order_delivered_customer_date AS delivered_date,
    DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date) AS delivery_days,
    oi.price AS item_price,
    oi.freight_value AS shipping_cost,
    (oi.price + oi.freight_value) AS total_sales_amount
FROM silver.order_items oi
LEFT JOIN silver.orders o
    ON oi.order_id = o.order_id
LEFT JOIN gold.dim_customers dc
    ON o.customer_id = dc.customer_id
LEFT JOIN gold.dim_products dp
    ON oi.product_id = dp.product_id;
GO


-- Verification Check
SELECT TOP 10 * gold.fact_sales
