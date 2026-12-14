/*
=======================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
=======================================================================================
Script Purpose:
    Loads raw data from external CSV files into the 'bronze' schema tables.
    Specifically, this procedure executes two main steps:
    - Empties all existing rows from the target Bronze tables via 'TRUNCATE'.
    - Ingests fresh records from the source CSV files using 'BULK INSERT'.

Parameters:
    None.
    This stored procedure accepts no input parameters and returns no values.

Usage Example:
    EXEC bronze.load_bronze;
=======================================================================================
*/

USE EcommerceDWH;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

	BEGIN TRY

	PRINT '=======================================';
	PRINT 'loading Bronze Layer';
	PRINT '=======================================';

	
	PRINT '>> Truncating Table: bronze.orders';
	TRUNCATE TABLE bronze.orders;
	
	PRINT '>> Inserting Data Into: bronze.orders';
	BULK INSERT bronze.orders
	FROM 'C:\Users\sitho\Downloads\datasets\olist_orders_dataset.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		FIELDQUOTE = '"',
		TABLOCK
	);
	

	
	PRINT '>> Truncating Table: bronze.order_items';
	TRUNCATE TABLE bronze.order_items;
	
	PRINT '>> Inserting Data Into: bronze.order_items';
	BULK INSERT bronze.order_items
	FROM 'C:\Users\sitho\Downloads\datasets\olist_order_items_dataset.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0X0a',
		FIELDQUOTE = '"',
		TABLOCK
	);
	


	
	PRINT '>> Truncating Table: bronze.customers';
	TRUNCATE TABLE bronze.customers;
	
	PRINT '>> Inserting Data Into: bronze.customers';
	BULK INSERT bronze.customers
	FROM 'C:\Users\sitho\Downloads\datasets\olist_customers_dataset.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0X0a',
		FIELDQUOTE = '"',
		TABLOCK
	);
	


	PRINT '>> Truncating Table: bronze.order_payments';
	TRUNCATE TABLE bronze.order_payments;
	
	PRINT '>> Inserting Data Into: bronze.order_payments';
	BULK INSERT bronze.order_payments
	FROM 'C:\Users\sitho\Downloads\datasets\olist_order_payments_dataset.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0X0a',
		FIELDQUOTE = '"',
		TABLOCK
	);
	



	PRINT '>> Truncating Table: bronze.products';
	TRUNCATE TABLE bronze.products
	
	PRINT '>> Inserting Data Into: bronze.products';
	BULK INSERT bronze.products
	FROM 'C:\Users\sitho\Downloads\datasets\olist_products_dataset.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0X0a',
		FIELDQUOTE = '"',
		TABLOCK
	);
	

	PRINT 'Bronze Layer Loaded Successfully!';
END TRY
BEGIN CATCH
	PRINT 'ERROR IN BRONZE LAYER' + ERROR_MESSAGE();
END CATCH
END;
GO

EXEC bronze.load_bronze;
GO




