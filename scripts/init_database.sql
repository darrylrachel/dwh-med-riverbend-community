/*
Create Database and Schemas

Script Purpose:
	This script creates a new database after checking if it already exists.
	If the database exists, it is dropped and recreated. Additionally, the script set up three schemas
	within the database: 'bronze', 'silver', 'gold'

WARNING:
	Running this script will drop the entire database if it exists.
	All data in the database will be permanently deleted. Proceed with caution
	and ensure you have proper backups before running this script

*/

USE master;
GO

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DWH_RiverbendCommunity')
BEGIN
	ALTER DATABASE DWH_RiverbendCommunity SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DWH_RiverbendCommunity;
END;
GO

CREATE DATABASE DWH_RiverbendCommunity;

USE DWH_RiverbendCommunity;
GO

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO