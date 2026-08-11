-- ============================================================
-- SAPS Crime Stats - Views, Stored Procedures & Power BI Helpers
-- ============================================================
USE SAPS_CrimeStats;
GO

-- ============================================================
-- VIEWS
-- ============================================================

-- View: Provincial Crime Summary for current FY
CREATE OR ALTER VIEW vw_ProvincialCrimeSummary AS
SELECT 
    p.ProvinceName,
    p.Region,
    ct.CrimeCategory,
    ct.CrimeSubType,
    ct.SeverityLevel,
    d.FinancialYear,
    SUM(f.ReportedCases) AS TotalCases,
    SUM(f.CasesSolved) AS TotalSolved,
    SUM(f.ArrestsMade) AS TotalArrests,
    ROUND(AVG(f.YoY_Change), 2) AS AvgYoYChange,
    ROUND(SUM(f.CasesPer100K), 2) AS CasesPer100K
FROM FACT_CRIME_STATS f
JOIN DIM_PROVINCE p ON f.ProvinceID = p.ProvinceID
JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
JOIN DIM_DATE d ON f.DateKey = d.DateKey
WHERE f.StationID IS NULL  -- Provincial aggregates only
GROUP BY p.ProvinceName, p.Region, ct.CrimeCategory, ct.CrimeSubType, ct.SeverityLevel, d.FinancialYear;
GO

-- View: Top 30 Murder Stations
CREATE OR ALTER VIEW vw_TopMurderStations AS
SELECT 
    s.StationName,
    p.ProvinceName,
    d.FinancialYear,
    f.ReportedCases AS MurderCases,
    f.CasesSolved,
    f.ArrestsMade,
    f.YoY_Change,
    RANK() OVER (PARTITION BY d.FinancialYear ORDER BY f.ReportedCases DESC) AS StationRank
FROM FACT_CRIME_STATS f
JOIN DIM_POLICE_STATION s ON f.StationID = s.StationID
JOIN DIM_PROVINCE p ON f.ProvinceID = p.ProvinceID
JOIN DIM_DATE d ON f.DateKey = d.DateKey
JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
WHERE ct.CrimeSubType = 'Murder';
GO

-- View: GBV Dashboard
CREATE OR ALTER VIEW vw_GBVDashboard AS
SELECT 
    p.ProvinceName,
    d.FinancialYear,
    d.QuarterName,
    g.VictimGender,
    g.VictimAgeGroup,
    ct.CrimeSubType,
    SUM(g.CasesReported) AS CasesReported,
    SUM(g.Convictions) AS Convictions,
    ROUND(CAST(SUM(g.Convictions) AS FLOAT) / NULLIF(SUM(g.CasesReported), 0) * 100, 2) AS ConvictionRatePct
FROM FACT_GBV_STATS g
JOIN DIM_PROVINCE p ON g.ProvinceID = p.ProvinceID
JOIN DIM_DATE d ON g.DateKey = d.DateKey
JOIN DIM_CRIME_TYPE ct ON g.CrimeTypeID = ct.CrimeTypeID
GROUP BY p.ProvinceName, d.FinancialYear, d.QuarterName, g.VictimGender, g.VictimAgeGroup, ct.CrimeSubType;
GO

-- View: Operation Performance
CREATE OR ALTER VIEW vw_OperationPerformance AS
SELECT 
    p.ProvinceName,
    d.FinancialYear,
    d.QuarterName,
    o.OperationName,
    SUM(o.ArrestsTotal) AS TotalArrests,
    SUM(o.FirearmsSeized) AS TotalFirearms,
    SUM(o.DrugsSeized_KG) AS TotalDrugsKG,
    SUM(o.VehiclesRecovered) AS TotalVehicles,
    ROUND(SUM(o.FirearmsSeized) * 1.0 / NULLIF(SUM(o.ArrestsTotal), 0) * 1000, 2) AS FirearmsPer1000Arrests
FROM FACT_OPERATION_STATS o
JOIN DIM_PROVINCE p ON o.ProvinceID = p.ProvinceID
JOIN DIM_DATE d ON o.DateKey = d.DateKey
GROUP BY p.ProvinceName, d.FinancialYear, d.QuarterName, o.OperationName;
GO

-- View: National Crime Trend (Time Series)
CREATE OR ALTER VIEW vw_NationalCrimeTrend AS
SELECT 
    d.FinancialYear,
    d.QuarterName,
    ct.CrimeSubType,
    SUM(f.ReportedCases) AS NationalCases,
    SUM(f.CasesSolved) AS NationalSolved,
    ROUND(AVG(f.YoY_Change), 2) AS AvgYoYChange
FROM FACT_CRIME_STATS f
JOIN DIM_DATE d ON f.DateKey = d.DateKey
JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
WHERE f.StationID IS NULL
GROUP BY d.FinancialYear, d.QuarterName, ct.CrimeSubType;
GO

-- View: Crime Hotspot Map Data
CREATE OR ALTER VIEW vw_CrimeHotspotMap AS
SELECT 
    s.StationName,
    p.ProvinceName,
    s.DistrictName,
    s.Latitude,
    s.Longitude,
    ct.CrimeSubType,
    f.ReportedCases,
    f.CasesPer100K,
    s.IsHighCrime,
    s.IsPresidential
FROM FACT_CRIME_STATS f
JOIN DIM_POLICE_STATION s ON f.StationID = s.StationID
JOIN DIM_PROVINCE p ON f.ProvinceID = p.ProvinceID
JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID;
GO

-- ============================================================
-- STORED PROCEDURES
-- ============================================================

-- SP: Get Province Crime Breakdown
CREATE OR ALTER PROCEDURE sp_GetProvinceCrimeBreakdown
    @ProvinceCode CHAR(2) = NULL,
    @FinancialYear VARCHAR(9) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        p.ProvinceName,
        ct.CrimeCategory,
        ct.CrimeSubType,
        d.FinancialYear,
        SUM(f.ReportedCases) AS TotalCases,
        SUM(f.CasesSolved) AS CasesSolved,
        ROUND(AVG(f.YoY_Change), 2) AS YoY_Change
    FROM FACT_CRIME_STATS f
    JOIN DIM_PROVINCE p ON f.ProvinceID = p.ProvinceID
    JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
    JOIN DIM_DATE d ON f.DateKey = d.DateKey
    WHERE f.StationID IS NULL
      AND (@ProvinceCode IS NULL OR p.ProvinceCode = @ProvinceCode)
      AND (@FinancialYear IS NULL OR d.FinancialYear = @FinancialYear)
    GROUP BY p.ProvinceName, ct.CrimeCategory, ct.CrimeSubType, d.FinancialYear
    ORDER BY TotalCases DESC;
END
GO

-- SP: Get National KPIs
CREATE OR ALTER PROCEDURE sp_GetNationalKPIs
    @FinancialYear VARCHAR(9) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        'Total Murder' AS KPI,
        SUM(CASE WHEN ct.CrimeSubType = 'Murder' THEN f.ReportedCases ELSE 0 END) AS Value,
        'cases' AS Unit
    FROM FACT_CRIME_STATS f
    JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
    JOIN DIM_DATE d ON f.DateKey = d.DateKey
    WHERE f.StationID IS NULL AND (@FinancialYear IS NULL OR d.FinancialYear = @FinancialYear)
    
    UNION ALL
    
    SELECT 
        'Total Rape',
        SUM(CASE WHEN ct.CrimeSubType = 'Rape' THEN f.ReportedCases ELSE 0 END),
        'cases'
    FROM FACT_CRIME_STATS f
    JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
    JOIN DIM_DATE d ON f.DateKey = d.DateKey
    WHERE f.StationID IS NULL AND (@FinancialYear IS NULL OR d.FinancialYear = @FinancialYear)
    
    UNION ALL
    
    SELECT 
        'Total Assault GBH',
        SUM(CASE WHEN ct.CrimeSubType = 'Assault GBH' THEN f.ReportedCases ELSE 0 END),
        'cases'
    FROM FACT_CRIME_STATS f
    JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
    JOIN DIM_DATE d ON f.DateKey = d.DateKey
    WHERE f.StationID IS NULL AND (@FinancialYear IS NULL OR d.FinancialYear = @FinancialYear)
    
    UNION ALL
    
    SELECT 
        'Total Arrests (Ops)',
        SUM(o.ArrestsTotal),
        'arrests'
    FROM FACT_OPERATION_STATS o
    JOIN DIM_DATE d ON o.DateKey = d.DateKey
    WHERE @FinancialYear IS NULL OR d.FinancialYear = @FinancialYear;
END
GO

-- SP: YoY Comparison by Province
CREATE OR ALTER PROCEDURE sp_GetYoYComparison
    @CrimeSubType VARCHAR(50) = 'Murder'
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        p.ProvinceName,
        SUM(CASE WHEN d.FinancialYear = '2022/2023' THEN f.ReportedCases ELSE 0 END) AS FY2223,
        SUM(CASE WHEN d.FinancialYear = '2023/2024' THEN f.ReportedCases ELSE 0 END) AS FY2324,
        ROUND(
            (SUM(CASE WHEN d.FinancialYear = '2023/2024' THEN f.ReportedCases ELSE 0 END) * 1.0
             / NULLIF(SUM(CASE WHEN d.FinancialYear = '2022/2023' THEN f.ReportedCases ELSE 0 END), 0) - 1) * 100,
            2
        ) AS YoY_ChangePct
    FROM FACT_CRIME_STATS f
    JOIN DIM_PROVINCE p ON f.ProvinceID = p.ProvinceID
    JOIN DIM_DATE d ON f.DateKey = d.DateKey
    JOIN DIM_CRIME_TYPE ct ON f.CrimeTypeID = ct.CrimeTypeID
    WHERE ct.CrimeSubType = @CrimeSubType AND f.StationID IS NULL
    GROUP BY p.ProvinceName
    ORDER BY FY2324 DESC;
END
GO

PRINT 'Views and stored procedures created successfully.';
GO