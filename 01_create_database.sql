-- ============================================================
-- SAPS South African Crime Statistics Database
-- Database: SAPS_CrimeStats
-- Author: OreateAI
-- Date: 2026-08-08
-- Description: Full SQL schema for South African Crime Dashboard
-- ============================================================

-- Create Database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SAPS_CrimeStats')
BEGIN
    CREATE DATABASE SAPS_CrimeStats;
END
GO

USE SAPS_CrimeStats;
GO

-- ============================================================
-- 1. DIM_PROVINCE - Province dimension table
-- ============================================================
IF OBJECT_ID('dbo.DIM_PROVINCE', 'U') IS NOT NULL DROP TABLE dbo.DIM_PROVINCE;
GO

CREATE TABLE dbo.DIM_PROVINCE (
    ProvinceID      INT PRIMARY KEY IDENTITY(1,1),
    ProvinceCode    CHAR(2) NOT NULL UNIQUE,
    ProvinceName    VARCHAR(50) NOT NULL,
    Region          VARCHAR(20) NOT NULL,     -- Coastal / Inland
    Population2024  BIGINT,                    -- Estimated population
    AreaKM2         DECIMAL(12,2),
    CreatedDate     DATETIME DEFAULT GETDATE()
);
GO

-- ============================================================
-- 2. DIM_CRIME_TYPE - Crime category dimension
-- ============================================================
IF OBJECT_ID('dbo.DIM_CRIME_TYPE', 'U') IS NOT NULL DROP TABLE dbo.DIM_CRIME_TYPE;
GO

CREATE TABLE dbo.DIM_CRIME_TYPE (
    CrimeTypeID     INT PRIMARY KEY IDENTITY(1,1),
    CrimeCategory   VARCHAR(50) NOT NULL,      -- Contact Crime / Property / etc
    CrimeSubType    VARCHAR(50) NOT NULL,      -- Murder, Rape, Assault, etc
    SeverityLevel   INT NOT NULL,              -- 1 (Low) to 5 (Critical)
    IsViolent       BIT NOT NULL DEFAULT 0,
    IsProperty      BIT NOT NULL DEFAULT 0,
    IsGBVRelated    BIT NOT NULL DEFAULT 0,    -- Gender-Based Violence
    CreatedDate     DATETIME DEFAULT GETDATE()
);
GO

-- ============================================================
-- 3. DIM_DATE - Date dimension for time intelligence
-- ============================================================
IF OBJECT_ID('dbo.DIM_DATE', 'U') IS NOT NULL DROP TABLE dbo.DIM_DATE;
GO

CREATE TABLE dbo.DIM_DATE (
    DateKey         INT PRIMARY KEY,           -- YYYYMMDD format
    FullDate        DATE NOT NULL,
    CalendarYear    INT NOT NULL,
    FinancialYear   VARCHAR(9) NOT NULL,       -- e.g., 2023/2024
    Quarter         INT NOT NULL,              -- 1-4
    QuarterName     VARCHAR(10) NOT NULL,      -- Q1, Q2, Q3, Q4
    MonthNumber     INT NOT NULL,
    MonthName       VARCHAR(10) NOT NULL,
    MonthShort      CHAR(3) NOT NULL,
    DayOfMonth      INT NOT NULL,
    DayOfWeek       INT NOT NULL,
    DayName         VARCHAR(10) NOT NULL,
    IsWeekend       BIT NOT NULL DEFAULT 0,
    IsHoliday       BIT NOT NULL DEFAULT 0
);
GO

-- ============================================================
-- 4. DIM_POLICE_STATION - Police station dimension
-- ============================================================
IF OBJECT_ID('dbo.DIM_POLICE_STATION', 'U') IS NOT NULL DROP TABLE dbo.DIM_POLICE_STATION;
GO

CREATE TABLE dbo.DIM_POLICE_STATION (
    StationID       INT PRIMARY KEY IDENTITY(1,1),
    StationCode     VARCHAR(10) NOT NULL UNIQUE,
    StationName     VARCHAR(100) NOT NULL,
    ProvinceID      INT NOT NULL,
    DistrictName    VARCHAR(50),
    Municipality    VARCHAR(50),
    Latitude        DECIMAL(10,6),
    Longitude       DECIMAL(10,6),
    IsHighCrime     BIT NOT NULL DEFAULT 0,    -- Top 30 stations flag
    IsPresidential  BIT NOT NULL DEFAULT 0,    -- Presidential priority station
    CreatedDate     DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Station_Province FOREIGN KEY (ProvinceID) REFERENCES DIM_PROVINCE(ProvinceID)
);
GO

-- ============================================================
-- 5. FACT_CRIME_STATS - Main fact table
-- ============================================================
IF OBJECT_ID('dbo.FACT_CRIME_STATS', 'U') IS NOT NULL DROP TABLE dbo.FACT_CRIME_STATS;
GO

CREATE TABLE dbo.FACT_CRIME_STATS (
    FactID          BIGINT PRIMARY KEY IDENTITY(1,1),
    DateKey         INT NOT NULL,
    ProvinceID      INT NOT NULL,
    CrimeTypeID     INT NOT NULL,
    StationID       INT,                       -- NULL for provincial aggregates
    ReportedCases   INT NOT NULL DEFAULT 0,
    CasesSolved     INT NOT NULL DEFAULT 0,
    ArrestsMade     INT NOT NULL DEFAULT 0,
    YoY_Change      DECIMAL(8,2),              -- Year-over-year % change
    QoQ_Change      DECIMAL(8,2),              -- Quarter-over-quarter % change
    CasesPer100K    DECIMAL(10,2),             -- Normalized rate
    CreatedDate     DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT FK_Fact_Date FOREIGN KEY (DateKey) REFERENCES DIM_DATE(DateKey),
    CONSTRAINT FK_Fact_Province FOREIGN KEY (ProvinceID) REFERENCES DIM_PROVINCE(ProvinceID),
    CONSTRAINT FK_Fact_CrimeType FOREIGN KEY (CrimeTypeID) REFERENCES DIM_CRIME_TYPE(CrimeTypeID),
    CONSTRAINT FK_Fact_Station FOREIGN KEY (StationID) REFERENCES DIM_POLICE_STATION(StationID)
);
GO

-- ============================================================
-- 6. FACT_GBV_STATS - Gender-Based Violence fact table
-- ============================================================
IF OBJECT_ID('dbo.FACT_GBV_STATS', 'U') IS NOT NULL DROP TABLE dbo.FACT_GBV_STATS;
GO

CREATE TABLE dbo.FACT_GBV_STATS (
    GBVFactID       BIGINT PRIMARY KEY IDENTITY(1,1),
    DateKey         INT NOT NULL,
    ProvinceID      INT NOT NULL,
    VictimGender    CHAR(1) NOT NULL,          -- M / F / U
    VictimAgeGroup  VARCHAR(10) NOT NULL,      -- Child / Teen / Adult / Senior
    CrimeTypeID     INT NOT NULL,
    CasesReported   INT NOT NULL DEFAULT 0,
    Convictions     INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_GBV_Date FOREIGN KEY (DateKey) REFERENCES DIM_DATE(DateKey),
    CONSTRAINT FK_GBV_Province FOREIGN KEY (ProvinceID) REFERENCES DIM_PROVINCE(ProvinceID),
    CONSTRAINT FK_GBV_CrimeType FOREIGN KEY (CrimeTypeID) REFERENCES DIM_CRIME_TYPE(CrimeTypeID)
);
GO

-- ============================================================
-- 7. FACT_OPERATION_STATS - Operation Shanela & other ops
-- ============================================================
IF OBJECT_ID('dbo.FACT_OPERATION_STATS', 'U') IS NOT NULL DROP TABLE dbo.FACT_OPERATION_STATS;
GO

CREATE TABLE dbo.FACT_OPERATION_STATS (
    OpFactID        BIGINT PRIMARY KEY IDENTITY(1,1),
    DateKey         INT NOT NULL,
    ProvinceID      INT NOT NULL,
    OperationName   VARCHAR(50) NOT NULL,      -- Operation Shanela / Lockdown / etc
    ArrestsTotal    INT NOT NULL DEFAULT 0,
    FirearmsSeized  INT NOT NULL DEFAULT 0,
    DrugsSeized_KG  DECIMAL(10,2) DEFAULT 0,
    VehiclesRecovered INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Op_Date FOREIGN KEY (DateKey) REFERENCES DIM_DATE(DateKey),
    CONSTRAINT FK_Op_Province FOREIGN KEY (ProvinceID) REFERENCES DIM_PROVINCE(ProvinceID)
);
GO

PRINT 'SAPS_CrimeStats database schema created successfully.';
GO