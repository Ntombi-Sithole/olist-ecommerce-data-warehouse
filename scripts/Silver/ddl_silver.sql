/*
==============================================================================================
DDL Script: Create Silver Tables
==============================================================================================
Script Purpose:
    Defines and reconstructs all tables within the 'silver' schema, removing any 
    pre-existing versions before recreating them. Execute this script whenever 
    you need to reset or update the Silver layer table definitions.
==============================================================================================
*/

IF OBJECT_ID ('silver.orders', 'U') IS NOT NULL
	DROP TABLE silver.orders;

CREATE TABLE silver.orders (
	order_id NVARCHAR(50),
	customer_id NVARCHAR(50), 
	order_status NVARCHAR(50),
	order_purchase_timestamp DATETIME2,
	order_approved_at DATETIME2,
	order_delivered_carrier_date DATETIME2,
	order_delivered_customer_date DATETIME2,
	order_estimated_delivery_date DATETIME2,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID('silver.order_items', 'U') IS NOT NULL
	DROP TABLE silver.order_items;

CREATE TABLE silver.order_items (
	order_id NVARCHAR(50),
	order_item_id  INT,
	product_id NVARCHAR(50),
	seller_id NVARCHAR(50),
	shipping_limit_date DATETIME2,
	price DECIMAL (10, 2),
	freight_value DECIMAL (10, 2),
	total_item_value DECIMAL(10, 2),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);


IF OBJECT_ID('silver.customers', 'U') IS NOT NULL
	DROP TABLE silver.customers;

CREATE TABLE silver.customers (
	customer_id NVARCHAR(50),
	customer_unique_id NVARCHAR(50),
	customer_zip_code_prefix NVARCHAR(20),
	customer_city NVARCHAR(100),
	customer_state NVARCHAR(20),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID('silver.order_payments', 'U') IS NOT NULL
	DROP TABLE silver.order_payments;

CREATE TABLE silver.order_payments (
	order_id NVARCHAR(50),
	payment_sequential INT,
	payment_type NVARCHAR(50),
	payment_installments INT,
	payment_value DECIMAL(10, 2),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);


IF OBJECT_ID('silver.products', 'U') IS NOT NULL
	DROP TABLE silver.products;

CREATE TABLE silver.products (
	product_id NVARCHAR(50),
	product_category_name NVARCHAR(100),
	product_name_length INT,
	product_description_length INT,
	product_photos_qty INT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
