/*
================================================================================================
DDL SCRIPT : CREATE BRONZE TABLES
================================================================================================
Script Purpose:
    Defines and builds all tables within the 'bronze' schema. If any of these tables 
    already exist, they will be deleted and recreated from scratch. Execute this script 
    whenever you need to reset or update the Bronze layer table structures.
================================================================================================
*/
IF OBJECT_ID ('bronze.orders', 'U') IS NOT NULL
	DROP TABLE bronze.orders;

CREATE TABLE bronze.orders (
	order_id NVARCHAR(50),
	customer_id NVARCHAR(50), 
	order_status NVARCHAR(50),
	order_purchase_timestamp DATETIME2,
	order_approved_at DATETIME2,
	order_delivered_carrier_date DATETIME2,
	order_delivered_customer_date DATETIME2,
	order_estimated_delivery_date DATETIME2
);

IF OBJECT_ID('bronze.order_items', 'U') IS NOT NULL
	DROP TABLE bronze.order_items;

CREATE TABLE bronze.order_items (
	order_id NVARCHAR(50),
	order_item_id  INT,
	product_id NVARCHAR(50),
	seller_id NVARCHAR(50),
	shipping_limit_date DATETIME2,
	price DECIMAL (10, 2),
	freight_value DECIMAL (10, 2)
);


IF OBJECT_ID('bronze.customers', 'U') IS NOT NULL
	DROP TABLE bronze.customers;

CREATE TABLE bronze.customers (
	customer_id NVARCHAR(50),
	customer_unique_id NVARCHAR(50),
	customer_zip_code_prefix NVARCHAR(20),
	customer_city NVARCHAR(100),
	customer_state NVARCHAR(20)
);

IF OBJECT_ID('bronze.order_payments', 'U') IS NOT NULL
	DROP TABLE bronze.order_payments;

CREATE TABLE bronze.order_payments (
	order_id NVARCHAR(50),
	payment_sequential INT,
	payment_type NVARCHAR(50),
	payment_installments INT,
	payment_value DECIMAL(10, 2)
);


IF OBJECT_ID('bronze.products', 'U') IS NOT NULL
	DROP TABLE bronze.products;

CREATE TABLE bronze.products (
	product_id NVARCHAR(50),
	product_category_name NVARCHAR(100),
	product_name_length INT,
	product_description_length INT,
	product_photos_qty INT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT
);
