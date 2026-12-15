# OList E-Commerce Data Warehouse (Medallion Architecture)

## Overview
An end-to-end SQL Data Warehouse implementing the **Medallion Architecture (Bronze, Silver, Gold)** to ingest, cleanse, validate, and model multi-table e-commerce operational data into a business-ready **Star Schema**.

Designed with a strong focus on **data integrity, auditability, and financial accuracy**, this pipeline transforms raw transactional CSV files from the Brazilian E-Commerce (Olist) dataset into structured analytical views for revenue reporting, customer segmentation, product analysis, and delivery performance tracking.

---

## Architecture & Data Flow

```text
[Raw CSV Sources] ---> [BRONZE LAYER] ---> [SILVER LAYER] ---> [GOLD LAYER (Star Schema)]
  - Orders               Raw Ingestion       Data Cleansing       - gold.fact_sales
  - Order Items          Truncate & Load     Deduplication        - gold.dim_customers
  - Customers            Exact Types         Quote Stripping      - gold.dim_products
  - Order Payments                           Null Handling
  - Products
```

### 1. Bronze Layer (Raw Ingestion)
* **Objective:** Ingest raw transactional and master CSV files (`orders`, `order_items`, `customers`, `payments`, `products`) into SQL Server with zero data loss.
* **Implementation:** Automated `bronze.load_bronze` stored procedure utilizing `TRUNCATE` and `BULK INSERT` with `TRY/CATCH` error handling to preserve exact source structures (`DATETIME2`, `DECIMAL(10, 2)`) for audit traceability.

### 2. Silver Layer (Data Cleansing & Standardization)
* **Objective:** Standardize formats, enforce primary key constraints, and resolve raw data anomalies prior to analytical modeling.
* **Key Transformations (`silver.load_silver`):**
  * **String & Quote Cleansing:** Stripped literal double quotes (`"`) and leading/trailing whitespace across all IDs and text attributes.
  * **Deduplication & Key Integrity:** Applied `ROW_NUMBER()` partitioning on primary and composite keys (`order_id`, `(order_id, order_item_id)`, `(order_id, payment_sequential)`) to prevent duplicate records.
  * **Text & Category Standardization:** Formatted city/state casing, normalized payment types (`credit_card` -> `credit card`), replaced underscores in product categories, and mapped missing categories to `'unknown'`.
  * **Null & Financial Handling:** Preserved meaningful `NULL` delivery timestamps for undelivered/canceled orders while defaulting null monetary amounts via `ISNULL(..., 0)` to ensure exact financial totals.

### 3. Gold Layer (Business-Ready Star Schema)
* **Objective:** Model cleansed Silver entities into a dimensional **Star Schema** using SQL views optimized for BI tools and ad-hoc analytics.
* **Views:**
  * **`gold.dim_customers`:** Unique customer profiles enriched with integer surrogate keys (`customer_key`) and standardized geographic locations (`zip_code`, `city`, `state`).
  * **`gold.dim_products`:** Clean product catalog with integer surrogate keys (`product_key`) and standardized product categories.
  * **`gold.fact_sales`:** Order-line transactional fact view linking `customer_key` and `product_key` alongside order timestamps, delivery turnaround time (`delivery_days`), item revenue, shipping costs, and `total_sales_amount`.

---

## Repository Structure

```text
ecommerce-data-warehouse/
├── datasets/                  # Raw Olist CSV source files
├── scripts/
│   ├── init_database.sql      # Database & Medallion schema initialization
│   ├── bronze/
│   │   ├── ddl_bronze.sql     # Bronze table definitions
│   │   └── proc_load_bronze.sql # Automated CSV bulk-load stored procedure
│   ├── silver/
│   │   ├── ddl_silver.sql     # Cleansed Silver table definitions with PKs
│   │   └── proc_load_silver.sql # ETL cleansing & deduplication stored procedure
│   └── gold/
│       └── ddl_gold.sql       # Star Schema Dimension & Fact views
└── README.md                  # Project documentation
```

---

## Tech Stack
* **Database Engine:** Microsoft SQL Server (T-SQL / SSMS)
* **Data Architecture:** Medallion Architecture (Bronze, Silver, Gold), Dimensional Modeling (Star Schema)
* **ETL & Data Quality:** Stored Procedures, Window Functions (`ROW_NUMBER`), Surrogate Key Generation, Null & Duplicate Handling

---

## Author
**Ntombikayise Sithole**  
Junior Data Engineer | Business & Accounting Graduate  
[LinkedIn Profile](https://linkedin.com/in/ntombikayise-sithole) | [GitHub Portfolio](https://github.com/Ntombi-Sithole)
