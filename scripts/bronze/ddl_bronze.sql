/*
========================================================================
DDL Script: Create Bronze Tables
========================================================================

Script Purpose:
	This script creates tables in the 'bronze' schema, dropping existing 
	tables if they already exist.

	Run this script to re-define the DDL structure of 'bronze' Tables
========================================================================
*/

IF OBJECT_ID ('bronze.attendance', 'U') IS NOT NULL
	DROP TABLE bronze.attendance;
CREATE TABLE bronze.attendance (
	attendance_id NVARCHAR(100),
	registration_id NVARCHAR(100),
	attendance_date NVARCHAR(100),
	attended NVARCHAR(100),
	minutes_attended NVARCHAR(100)
);

IF OBJECT_ID ('bronze.customers', 'U') IS NOT NULL
	DROP TABLE bronze.customers;
CREATE TABLE bronze.customers (
	customer_id NVARCHAR(100),
	signup_date NVARCHAR(100),
	age NVARCHAR(100),
	segment NVARCHAR(100),
	city NVARCHAR(100),
	acquisition_channel NVARCHAR(100),
	gender NVARCHAR(100),
	household_size NVARCHAR(100),
	first_program_date NVARCHAR(100)
);

IF OBJECT_ID ('bronze.marketing_campaigns', 'U') IS NOT NULL
	DROP TABLE bronze.marketing_campaigns;
CREATE TABLE bronze.marketing_campaigns (
	campaign_id NVARCHAR(100),
	campaign_date NVARCHAR(100),
	channel NVARCHAR(100),
	campaign_name NVARCHAR(100),
	spend NVARCHAR(100),
	impressions NVARCHAR(100),
	clicks NVARCHAR(100),
	conversions NVARCHAR(100)
);

IF OBJECT_ID ('bronze.programs', 'U') IS NOT NULL
	DROP TABLE bronze.programs;
CREATE TABLE bronze.programs (
	program_id NVARCHAR(100),
	program_name NVARCHAR(100),
	category NVARCHAR(100),
	location NVARCHAR(100),
	price NVARCHAR(100),
	capacity NVARCHAR(100),
	program_start NVARCHAR(100),
	program_end NVARCHAR(100),
	instructor_id NVARCHAR(100),
	program_status NVARCHAR(100)
);

IF OBJECT_ID ('bronze.registrations', 'U') IS NOT NULL
	DROP TABLE bronze.registrations;
CREATE TABLE bronze.registrations (
	registration_id NVARCHAR(100),
	customer_id NVARCHAR(100),
	program_id NVARCHAR(100),
	registration_date NVARCHAR(100),
	amount_paid NVARCHAR(100),
	discount_pct NVARCHAR(100),
	status NVARCHAR(100),
	payment_method NVARCHAR(100),
	campaign_id NVARCHAR(100)
);