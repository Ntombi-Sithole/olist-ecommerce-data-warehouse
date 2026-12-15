/*
==========================================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
==========================================================================================
Script Purpose:
    Orchestrates the ETL (Extract, Transform, Load) pipeline to populate all tables 
    within the 'silver' schema using cleansed data from the 'bronze' layer.

Actions Performed:
    - Clears existing records from all Silver tables via 'TRUNCATE'.
    - Loads standardized, deduplicated, and validated records from Bronze into Silver.

Parameters:
    None.
    This stored procedure accepts no input arguments and does not return any values.

Usage Example:
    EXEC silver.load_silver;
==========================================================================================
*/

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
    BEGIN TRY

    PRINT '======================================================='
    PRINT 'Loading Silver Layer'
    PRINT '======================================================='

        PRINT '>> Truncating Table: silver.orders';
        TRUNCATE TABLE silver.orders;
        PRINT '>> Inserting Data Into: silver.orders';
        INSERT INTO silver.orders (
            order_id,
            customer_id,
            order_status,
            order_purchase_timestamp,
            order_approved_at,
            order_delivered_carrier_date,
            order_delivered_customer_date,
            order_estimated_delivery_date)


        SELECT 
            TRIM(REPLACE(order_id, '"', '')) AS order_id,
            TRIM(REPLACE(customer_id, '"', '')) AS customer_id,
            LOWER(TRIM(REPLACE(order_status, '"', ''))) AS order_status,
            order_purchase_timestamp,
            order_approved_at,
            order_delivered_carrier_date,
            order_delivered_customer_date,
            order_estimated_delivery_date
        FROM bronze.orders
        WHERE order_id IS NOT NULL;

       
        
        PRINT '>> Truncating Table: silver.order_items';
        TRUNCATE TABLE silver.order_items;
        PRINT '>> Inserting Data Into: silver.order_items';
        INSERT INTO silver.order_items(
            order_id,
            order_item_id,
            product_id,
            seller_id,
            shipping_limit_date,
            price,
            freight_value,
            total_item_value)

        SELECT 
            TRIM(REPLACE(order_id, '"', '')) AS order_id,
            order_item_id,
            TRIM(REPLACE(product_id,'"','')) AS product_id,
            TRIM(REPLACE(seller_id,'"','')) AS seller_id,
            shipping_limit_date,
            ISNULL(price, 0) AS price,
            ISNULL(freight_value, 0) AS freight_value,
            ISNULL(price, 0) + ISNULL(freight_value, 0) AS total_item_value
        FROM (
	        SELECT *,
	        ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY shipping_limit_date DESC) as flag_last
	        FROM bronze.order_items
        )t WHERE flag_last = 1;



        PRINT '>> Truncating Table: silver.customers';
        TRUNCATE TABLE silver.customers;
        PRINT '>> Inserting Data Into: silver.customers';
        INSERT INTO silver.customers(
            customer_id,
            customer_unique_id,
            customer_zip_code_prefix,
            customer_city,
            customer_state)


        SELECT 
            TRIM(REPLACE(customer_id, '"', '')) AS customer_id,
            TRIM(REPLACE(customer_unique_id, '"', '')) AS customer_unique_id,
            TRIM(REPLACE(customer_zip_code_prefix, '"', '')) AS customer_zip_code_prefix,
            UPPER(LEFT(TRIM(customer_city), 1)) + LOWER(SUBSTRING(TRIM(customer_city), 2, LEN(TRIM(customer_city)))) AS customer_city,
            UPPER(TRIM(customer_state)) AS customer_state
        FROM bronze.customers
        WHERE customer_id IS NOT NULL;

        PRINT '>> Truncating Table: silver.order_payments';
        TRUNCATE TABLE silver.order_payments;
        PRINT '>> Inserting Data Into: silver.order_payments';
        INSERT INTO silver.order_payments(
            order_id,
            payment_sequential,
            payment_type,
            payment_installments,
            payment_value)


        SELECT 
            TRIM(REPLACE(order_id, '"', '')) AS order_id,
	        payment_sequential,
	        REPLACE(LOWER(TRIM(payment_type)), '_', ' ') AS payment_type,
	        ISNULL(payment_installments, 1) AS payment_installments,
	        ISNULL(payment_value, 0) AS payment_value
        FROM bronze.order_payments
        WHERE order_id IS NOT NULL;



        PRINT '>> Truncating Table: silver.products';
        TRUNCATE TABLE silver.products;
        PRINT '>> Inserting Data Into: silver.ptoducts';
        INSERT INTO silver.products(
            product_id,
            product_category_name,
            product_name_length,
            product_description_length,
            product_photos_qty,
            product_weight_g,
            product_length_cm,
            product_height_cm,
            product_width_cm)


        SELECT 
            TRIM(REPLACE(product_id, '"', '')) AS product_id,
            REPLACE(COALESCE(NULLIF(TRIM(REPLACE(product_category_name, '"', '')), ''), 'unknown'), '_', ' ') AS product_category_name,
            ISNULL(product_name_length, 0) AS product_name_length,
            ISNULL(product_description_length, 0) AS product_description_length,
            ISNULL(product_photos_qty, 0) AS product_photos_qty,
            ISNULL(product_weight_g, 0) AS product_weight_g,
            ISNULL(product_length_cm, 0) AS product_length_cm,
            ISNULL(product_height_cm, 0) AS product_height_cm,
            ISNULL(product_width_cm, 0 ) AS product_width_cm
        FROM bronze.products
        WHERE product_id IS NOT NULL;

        PRINT 'Silver Layer Loaded Successfully!';
  END TRY
  BEGIN CATCH
      PRINT 'ERROR IN SILVER LAYER: ' + ERROR_MESSAGE();
  END CATCH
  END;
  GO

EXEC silver.load_silver;
GO
