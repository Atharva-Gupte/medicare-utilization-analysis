/*
=============================================================================
CMS Medicare & Medicaid Utilization Analysis Database
Database Schema Setup Script
Author: Your Name
Date: September 2025
=============================================================================
*/

-- Create Database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'CMSUtilizationAnalysis')
BEGIN
    CREATE DATABASE CMSUtilizationAnalysis;
END
GO

USE CMSUtilizationAnalysis;
GO

-- Drop tables if they exist (for clean setup)
IF OBJECT_ID('dbo.ProviderServices', 'U') IS NOT NULL DROP TABLE dbo.ProviderServices;
IF OBJECT_ID('dbo.Providers', 'U') IS NOT NULL DROP TABLE dbo.Providers;
IF OBJECT_ID('dbo.ServiceCodes', 'U') IS NOT NULL DROP TABLE dbo.ServiceCodes;
IF OBJECT_ID('dbo.States', 'U') IS NOT NULL DROP TABLE dbo.States;
GO

-- States Dimension Table
CREATE TABLE dbo.States (
    StateCode CHAR(2) PRIMARY KEY,
    StateName VARCHAR(50) NOT NULL,
    Region VARCHAR(20)
);
GO

-- Service Codes Dimension Table (CPT/HCPCS Codes)
CREATE TABLE dbo.ServiceCodes (
    ServiceCodeID INT IDENTITY(1,1) PRIMARY KEY,
    HCPCS_Code VARCHAR(10) NOT NULL UNIQUE,
    ServiceDescription VARCHAR(500),
    ServiceCategory VARCHAR(100),
    IsHighCost BIT DEFAULT 0
);
GO

-- Providers Dimension Table
CREATE TABLE dbo.Providers (
    ProviderID INT IDENTITY(1,1) PRIMARY KEY,
    NPI BIGINT NOT NULL UNIQUE,
    ProviderLastName VARCHAR(100),
    ProviderFirstName VARCHAR(100),
    ProviderType VARCHAR(100),
    ProviderCity VARCHAR(100),
    StateCode CHAR(2),
    ProviderZipCode VARCHAR(10),
    CONSTRAINT FK_Provider_State FOREIGN KEY (StateCode) REFERENCES dbo.States(StateCode)
);
GO

-- Provider Services Fact Table
CREATE TABLE dbo.ProviderServices (
    ServiceID INT IDENTITY(1,1) PRIMARY KEY,
    ProviderID INT NOT NULL,
    ServiceCodeID INT NOT NULL,
    ServiceYear INT NOT NULL,
    NumberOfServices INT,
    NumberOfBeneficiaries INT,
    TotalSubmittedCharges DECIMAL(18,2),
    TotalMedicareAllowed DECIMAL(18,2),
    TotalMedicarePayment DECIMAL(18,2),
    AverageSubmittedCharge DECIMAL(18,2),
    AverageMedicareAllowed DECIMAL(18,2),
    AverageMedicarePayment DECIMAL(18,2),
    CONSTRAINT FK_Service_Provider FOREIGN KEY (ProviderID) REFERENCES dbo.Providers(ProviderID),
    CONSTRAINT FK_Service_Code FOREIGN KEY (ServiceCodeID) REFERENCES dbo.ServiceCodes(ServiceCodeID)
);
GO

-- Create Indexes for Performance
CREATE NONCLUSTERED INDEX IX_ProviderServices_Provider 
ON dbo.ProviderServices(ProviderID);

CREATE NONCLUSTERED INDEX IX_ProviderServices_ServiceCode 
ON dbo.ProviderServices(ServiceCodeID);

CREATE NONCLUSTERED INDEX IX_ProviderServices_Year 
ON dbo.ProviderServices(ServiceYear);

CREATE NONCLUSTERED INDEX IX_ProviderServices_Payment 
ON dbo.ProviderServices(TotalMedicarePayment DESC);

CREATE NONCLUSTERED INDEX IX_Providers_State 
ON dbo.Providers(StateCode);

CREATE NONCLUSTERED INDEX IX_Providers_Type 
ON dbo.Providers(ProviderType);
GO

PRINT 'Database schema created successfully!';
GO