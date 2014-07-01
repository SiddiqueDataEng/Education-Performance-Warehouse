/*
 * Education Performance Warehouse
 * Project #38 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, OLAP
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'EducationDW')
BEGIN
    ALTER DATABASE EducationDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EducationDW;
END
GO

CREATE DATABASE EducationDW
ON PRIMARY
(
    NAME = 'EducationDW_Data',
    FILENAME = 'C:\SQLData\EducationDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'EducationDW_Log',
    FILENAME = 'C:\SQLData\EducationDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE EducationDW SET RECOVERY SIMPLE;
ALTER DATABASE EducationDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE EducationDW;
GO

PRINT 'Database EducationDW created successfully';
PRINT 'Project: Education Performance Warehouse';
PRINT 'Description: Academic performance trends analysis';
GO
