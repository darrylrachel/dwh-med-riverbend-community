/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

    -- Variables
    DECLARE
        @start_time DATETIME,
        @end_time DATETIME,
        @batch_start_time DATETIME,
        @batch_end_time DATETIME;

    BEGIN TRY

        SET @batch_start_time = GETDATE();
		PRINT 'Loading Bronze Layer';
		PRINT '===================================================';
		
        PRINT '>> Truncating Table: bronze.attendance';
        TRUNCATE TABLE bronze.attendance;

        SET @start_time = GETDATE();
        PRINT 'Inserting Data Into: bronze.attendance';
        BULK INSERT bronze.attendance
        FROM 'C:\Users\rache\DataProjects\projects\dwh-med-riverbend-community\datasets\Attendance.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST (DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ---------------';


        PRINT '>> Truncating Table: bronze.customers';
        TRUNCATE TABLE bronze.customers;

        SET @start_time = GETDATE();
        PRINT 'Inserting Data Into: bronze.customers';
        BULK INSERT bronze.customers
        FROM 'C:\Users\rache\DataProjects\projects\dwh-med-riverbend-community\datasets\Customers.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST (DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ---------------';


        PRINT '>> Truncating Table: bronze.marketing_campaigns';
        TRUNCATE TABLE bronze.marketing_campaigns;

        SET @start_time = GETDATE();
        PRINT 'Inserting Data Into: bronze.marketing_campaigns';
        BULK INSERT bronze.marketing_campaigns
        FROM 'C:\Users\rache\DataProjects\projects\dwh-med-riverbend-community\datasets\Marketing_Campaigns.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST (DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ---------------';


        PRINT '>> Truncating Table: bronze.programs';
        TRUNCATE TABLE bronze.programs;

        SET @start_time = GETDATE();
        PRINT 'Inserting Data Into: bronze.programs';
        BULK INSERT bronze.programs
        FROM 'C:\Users\rache\DataProjects\projects\dwh-med-riverbend-community\datasets\Programs.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST (DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ---------------';


        PRINT '>> Truncating Table: bronze.registrations';
        TRUNCATE TABLE bronze.registrations;

        SET @start_time = GETDATE();
        PRINT 'Inserting Data Into: bronze.registrations';
        BULK INSERT bronze.registrations
        FROM 'C:\Users\rache\DataProjects\projects\dwh-med-riverbend-community\datasets\Registrations.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST (DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> ---------------';

        SET @batch_end_time = GETDATE();
		PRINT '---------------------------------------------------';
		PRINT 'Loading Bronze Layer is Complete';
		PRINT '  - Total Load Duration: ' + CAST (DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '---------------------------------------------------';

	END TRY
	BEGIN CATCH
		PRINT '---------------------------------------------------';
		PRINT 'ERROR LOADING BRONZE LAYER';
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '---------------------------------------------------';
	END CATCH

END