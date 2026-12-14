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
