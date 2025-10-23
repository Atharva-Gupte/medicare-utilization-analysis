/*
=============================================================================
CMS Medicare & Medicaid Utilization Analysis
Sample Data Generation Script
Note: This generates realistic sample data for demonstration.
In production, you would import actual CMS data files.
=============================================================================
*/

USE CMSUtilizationAnalysis;
GO

-- Generate Sample Providers (5000 providers across all states)
DECLARE @i INT = 1;
DECLARE @StateCount INT = (SELECT COUNT(*) FROM dbo.States);
DECLARE @States TABLE (RowNum INT, StateCode CHAR(2));

INSERT INTO @States
SELECT ROW_NUMBER() OVER (ORDER BY StateCode), StateCode FROM dbo.States;

WHILE @i <= 5000
BEGIN
    DECLARE @StateIdx INT = (@i % @StateCount) + 1;
    DECLARE @State CHAR(2) = (SELECT StateCode FROM @States WHERE RowNum = @StateIdx);
    DECLARE @ProviderTypes TABLE (TypeName VARCHAR(100));
    
    INSERT INTO @ProviderTypes VALUES 
        ('Internal Medicine'),('Family Practice'),('Cardiology'),
        ('Orthopedic Surgery'),('General Surgery'),('Emergency Medicine'),
        ('Radiology'),('Pathology'),('Gastroenterology'),('Psychiatry');
    
    INSERT INTO dbo.Providers (NPI, ProviderLastName, ProviderFirstName, ProviderType, ProviderCity, StateCode, ProviderZipCode)
    VALUES (
        1000000000 + @i,
        'Provider' + CAST(@i AS VARCHAR(10)),
        'Doctor',
        (SELECT TOP 1 TypeName FROM @ProviderTypes ORDER BY NEWID()),
        'City' + CAST(@StateIdx AS VARCHAR(10)),
        @State,
        CAST((10000 + (@i % 90000)) AS VARCHAR(10))
    );
    
    SET @i = @i + 1;
END;
GO

-- Generate Sample Provider Services Data (realistic utilization patterns)
DECLARE @ProviderID INT;
DECLARE @ServiceCodeID INT;
DECLARE @NumServices INT;
DECLARE @NumBeneficiaries INT;
DECLARE @AvgCharge DECIMAL(18,2);
DECLARE @AvgAllowed DECIMAL(18,2);
DECLARE @AvgPayment DECIMAL(18,2);
DECLARE @counter INT = 1;

-- Create diverse service records
WHILE @counter <= 50000
BEGIN
    -- Random provider and service
    SET @ProviderID = (SELECT TOP 1 ProviderID FROM dbo.Providers ORDER BY NEWID());
    SET @ServiceCodeID = (SELECT TOP 1 ServiceCodeID FROM dbo.ServiceCodes ORDER BY NEWID());
    
    -- Generate realistic numbers based on service type
    DECLARE @IsHighCost BIT = (SELECT IsHighCost FROM dbo.ServiceCodes WHERE ServiceCodeID = @ServiceCodeID);
    
    IF @IsHighCost = 1
    BEGIN
        SET @NumServices = ABS(CHECKSUM(NEWID())) % 50 + 5; -- High cost: 5-55 services
        SET @AvgCharge = (ABS(CHECKSUM(NEWID())) % 5000 + 1000); -- $1000-$6000
        SET @AvgAllowed = @AvgCharge * 0.65; -- 65% of submitted
        SET @AvgPayment = @AvgAllowed * 0.80; -- 80% of allowed
    END
    ELSE
    BEGIN
        SET @NumServices = ABS(CHECKSUM(NEWID())) % 500 + 50; -- Regular: 50-550 services
        SET @AvgCharge = (ABS(CHECKSUM(NEWID())) % 300 + 50); -- $50-$350
        SET @AvgAllowed = @AvgCharge * 0.70; -- 70% of submitted
        SET @AvgPayment = @AvgAllowed * 0.80; -- 80% of allowed
    END;
    
    SET @NumBeneficiaries = (@NumServices * 0.7); -- Average 70% unique beneficiaries
    
    INSERT INTO dbo.ProviderServices (
        ProviderID, ServiceCodeID, ServiceYear, NumberOfServices, NumberOfBeneficiaries,
        TotalSubmittedCharges, TotalMedicareAllowed, TotalMedicarePayment,
        AverageSubmittedCharge, AverageMedicareAllowed, AverageMedicarePayment
    )
    VALUES (
        @ProviderID,
        @ServiceCodeID,
        2022,
        @NumServices,
        @NumBeneficiaries,
        @AvgCharge * @NumServices,
        @AvgAllowed * @NumServices,
        @AvgPayment * @NumServices,
        @AvgCharge,
        @AvgAllowed,
        @AvgPayment
    );
    
    SET @counter = @counter + 1;
END;
GO

-- Display summary statistics
DECLARE @ProviderCount INT;
DECLARE @ServiceCount INT;
DECLARE @TotalPayment DECIMAL(18,2);
DECLARE @TotalBeneficiaries INT;

-- Store query results in variables first
SET @ProviderCount = (SELECT COUNT(*) FROM dbo.Providers);
SET @ServiceCount = (SELECT COUNT(*) FROM dbo.ProviderServices);
SET @TotalPayment = (SELECT SUM(TotalMedicarePayment) FROM dbo.ProviderServices);
SET @TotalBeneficiaries = (SELECT SUM(NumberOfBeneficiaries) FROM dbo.ProviderServices);

-- Now print the variables
PRINT '';
PRINT '===========================================';
PRINT 'Sample data generation complete!';
PRINT '===========================================';
PRINT 'Providers: ' + CAST(@ProviderCount AS VARCHAR(10));
PRINT 'Service Records: ' + CAST(@ServiceCount AS VARCHAR(10));
PRINT 'Total Medicare Payments: $' + FORMAT(@TotalPayment, 'N2');
PRINT 'Total Beneficiaries: ' + FORMAT(@TotalBeneficiaries, 'N0');
PRINT '===========================================';
GO