USE CMSUtilizationAnalysis;
GO

-- Method 1: Using variables (like we just learned!)
DECLARE @ProviderCount INT;
DECLARE @ServiceCount INT;
DECLARE @TotalPayment DECIMAL(18,2);
DECLARE @TotalBeneficiaries INT;

SET @ProviderCount = (SELECT COUNT(*) FROM dbo.Providers);
SET @ServiceCount = (SELECT COUNT(*) FROM dbo.ProviderServices);
SET @TotalPayment = (SELECT SUM(TotalMedicarePayment) FROM dbo.ProviderServices);
SET @TotalBeneficiaries = (SELECT SUM(NumberOfBeneficiaries) FROM dbo.ProviderServices);

PRINT '========================================';
PRINT 'DATABASE VALIDATION REPORT';
PRINT '========================================';
PRINT 'Providers: ' + FORMAT(@ProviderCount, 'N0');
PRINT 'Service Records: ' + FORMAT(@ServiceCount, 'N0');
PRINT 'Total Medicare Payments: $' + FORMAT(@TotalPayment, 'N2');
PRINT 'Total Beneficiaries: ' + FORMAT(@TotalBeneficiaries, 'N0');
PRINT '========================================';
GO

-- Method 2: Display as a result set (easier to read!)
SELECT 
    'Summary Statistics' AS ReportType,
    (SELECT COUNT(*) FROM dbo.Providers) AS TotalProviders,
    (SELECT COUNT(*) FROM dbo.ProviderServices) AS TotalServiceRecords,
    FORMAT((SELECT SUM(TotalMedicarePayment) FROM dbo.ProviderServices), 'C', 'en-US') AS TotalMedicarePayments,
    FORMAT((SELECT SUM(NumberOfBeneficiaries) FROM dbo.ProviderServices), 'N0') AS TotalBeneficiaries;
GO

-- Method 3: Sample data preview
SELECT TOP 5 
    p.ProviderType,
    p.StateCode,
    sc.ServiceDescription,
    ps.NumberOfServices,
    FORMAT(ps.TotalMedicarePayment, 'C2', 'en-US') AS Payment
FROM dbo.ProviderServices ps
INNER JOIN dbo.Providers p ON ps.ProviderID = p.ProviderID
INNER JOIN dbo.ServiceCodes sc ON ps.ServiceCodeID = sc.ServiceCodeID
ORDER BY ps.TotalMedicarePayment DESC;
GO