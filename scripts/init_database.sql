/*
=============================================================================
Create Database and Schemas
=============================================================================
Script Purpose:
    This script creates a new database named 'EcommerceDWH' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas 
    within the database: 'bronze', 'silver', and 'gold'.
	
WARNING:
    Running this script will drop the entire 'EcommerceDWH' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caution 
    and ensure you have proper backups before running this script.
*/

USE Master;
GO

--Drop and recreate the 'EcommerceDWH' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'EcommerceDWH')
BEGIN
    ALTER DATABASE EcommerceDWH SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EcommerceDWH
END;
GO

-- Create the 'EcommerceDWH' database
CREATE DATABASE EcommerceDWH;

USE EcommerceDWH;


-- Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
