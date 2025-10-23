/*
=============================================================================
CMS Medicare & Medicaid Utilization Analysis
Reference Data Population Script
=============================================================================
*/

USE CMSUtilizationAnalysis;
GO

-- Populate States Reference Table
INSERT INTO dbo.States (StateCode, StateName, Region) VALUES
('AL', 'Alabama', 'Southeast'),
('AK', 'Alaska', 'West'),
('AZ', 'Arizona', 'Southwest'),
('AR', 'Arkansas', 'South'),
('CA', 'California', 'West'),
('CO', 'Colorado', 'West'),
('CT', 'Connecticut', 'Northeast'),
('DE', 'Delaware', 'Northeast'),
('FL', 'Florida', 'Southeast'),
('GA', 'Georgia', 'Southeast'),
('HI', 'Hawaii', 'West'),
('ID', 'Idaho', 'West'),
('IL', 'Illinois', 'Midwest'),
('IN', 'Indiana', 'Midwest'),
('IA', 'Iowa', 'Midwest'),
('KS', 'Kansas', 'Midwest'),
('KY', 'Kentucky', 'South'),
('LA', 'Louisiana', 'South'),
('ME', 'Maine', 'Northeast'),
('MD', 'Maryland', 'Northeast'),
('MA', 'Massachusetts', 'Northeast'),
('MI', 'Michigan', 'Midwest'),
('MN', 'Minnesota', 'Midwest'),
('MS', 'Mississippi', 'South'),
('MO', 'Missouri', 'Midwest'),
('MT', 'Montana', 'West'),
('NE', 'Nebraska', 'Midwest'),
('NV', 'Nevada', 'West'),
('NH', 'New Hampshire', 'Northeast'),
('NJ', 'New Jersey', 'Northeast'),
('NM', 'New Mexico', 'Southwest'),
('NY', 'New York', 'Northeast'),
('NC', 'North Carolina', 'Southeast'),
('ND', 'North Dakota', 'Midwest'),
('OH', 'Ohio', 'Midwest'),
('OK', 'Oklahoma', 'South'),
('OR', 'Oregon', 'West'),
('PA', 'Pennsylvania', 'Northeast'),
('RI', 'Rhode Island', 'Northeast'),
('SC', 'South Carolina', 'Southeast'),
('SD', 'South Dakota', 'Midwest'),
('TN', 'Tennessee', 'South'),
('TX', 'Texas', 'South'),
('UT', 'Utah', 'West'),
('VT', 'Vermont', 'Northeast'),
('VA', 'Virginia', 'Southeast'),
('WA', 'Washington', 'West'),
('WV', 'West Virginia', 'South'),
('WI', 'Wisconsin', 'Midwest'),
('WY', 'Wyoming', 'West'),
('DC', 'District of Columbia', 'Northeast');
GO

-- Populate Common CPT/HCPCS Service Codes
INSERT INTO dbo.ServiceCodes (HCPCS_Code, ServiceDescription, ServiceCategory, IsHighCost) VALUES
('99213', 'Office/Outpatient Visit, Established Patient, Level 3', 'Evaluation & Management', 0),
('99214', 'Office/Outpatient Visit, Established Patient, Level 4', 'Evaluation & Management', 0),
('99232', 'Subsequent Hospital Care', 'Evaluation & Management', 0),
('99233', 'Subsequent Hospital Care, High Complexity', 'Evaluation & Management', 0),
('99285', 'Emergency Department Visit, High Complexity', 'Emergency Medicine', 1),
('93000', 'Electrocardiogram (ECG), Complete', 'Diagnostic Testing', 0),
('93306', 'Echocardiography, Complete', 'Diagnostic Testing', 1),
('71046', 'Chest X-ray, 2 Views', 'Radiology', 0),
('71260', 'CT Scan, Chest with Contrast', 'Radiology', 1),
('72148', 'MRI Lumbar Spine without Contrast', 'Radiology', 1),
('73721', 'MRI, Any Joint of Lower Extremity', 'Radiology', 1),
('80053', 'Comprehensive Metabolic Panel', 'Laboratory', 0),
('85025', 'Complete Blood Count (CBC) with Differential', 'Laboratory', 0),
('36415', 'Venipuncture', 'Laboratory', 0),
('G0438', 'Annual Wellness Visit, Initial', 'Preventive Care', 0),
('G0439', 'Annual Wellness Visit, Subsequent', 'Preventive Care', 0),
('45378', 'Colonoscopy, Flexible', 'Gastroenterology', 1),
('43239', 'Upper GI Endoscopy with Biopsy', 'Gastroenterology', 1),
('27447', 'Total Knee Arthroplasty', 'Surgery', 1),
('27130', 'Total Hip Arthroplasty', 'Surgery', 1),
('33533', 'Coronary Artery Bypass, Single Graft', 'Cardiac Surgery', 1),
('92928', 'Percutaneous Coronary Intervention (Stent)', 'Interventional Cardiology', 1),
('99203', 'Office/Outpatient Visit, New Patient, Level 3', 'Evaluation & Management', 0),
('99204', 'Office/Outpatient Visit, New Patient, Level 4', 'Evaluation & Management', 0),
('96372', 'Therapeutic/Diagnostic Injection', 'Injections', 0),
('J0135', 'Injection, Adalimumab', 'Drugs', 1),
('J9035', 'Injection, Bevacizumab', 'Chemotherapy', 1),
('J1745', 'Injection, Infliximab', 'Drugs', 1),
('90834', 'Psychotherapy, 45 Minutes', 'Mental Health', 0),
('90837', 'Psychotherapy, 60 Minutes', 'Mental Health', 0);
GO

DECLARE @StateCount INT = (SELECT COUNT(*) FROM dbo.States);
DECLARE @ServiceCount INT = (SELECT COUNT(*) FROM dbo.ServiceCodes);

PRINT 'Reference data populated successfully!';
PRINT 'States: ' + CAST(@StateCount AS VARCHAR(10));
PRINT 'Service Codes: ' + CAST(@ServiceCount AS VARCHAR(10));
GO