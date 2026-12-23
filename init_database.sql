/*
==========================================================
Create database and schemas
==========================================================
Script purpose:
				The script creates a new db named DataWarehouse after checking if it already exists.
				If the db exists, it is dropped and recreated.Moreover, teh script creates three schemas
				bronze, silver and gold within the database.
*/
	
--- drop and recreate the database DataWarehouse 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse
END;
GO

--- Create Database Warehouse
CREATE DATABASE DataWarehouse;

--- Use the newly created database
USE DataWarehouse;

-- create schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
