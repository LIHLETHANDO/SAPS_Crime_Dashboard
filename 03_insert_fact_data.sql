-- ============================================================
-- SAPS Crime Stats - Fact Data Population (Sample Annual 2023/24)
-- ============================================================
USE SAPS_CrimeStats;
GO

-- Helper to get DateKey for financial year end
DECLARE @FY2324 INT = 20240331;  -- 31 March 2024
DECLARE @FY2425 INT = 20250331;  -- 31 March 2025

-- Clear existing sample facts
DELETE FROM FACT_CRIME_STATS;
GO

-- ----------------------------------------------------------
-- Provincial Annual Crime Stats 2023/24 (Total by Province)
-- ----------------------------------------------------------
INSERT INTO FACT_CRIME_STATS (DateKey, ProvinceID, CrimeTypeID, StationID, ReportedCases, CasesSolved, ArrestsMade, YoY_Change, CasesPer100K)
VALUES
-- Eastern Cape
(@FY2324, 1, 1, NULL, 4036, 1845, 2100, -4.2, 57.6),   -- Murder
(@FY2324, 1, 2, NULL, 5182, 2200, 2500, -2.8, 73.9),   -- Attempted Murder
(@FY2324, 1, 3, NULL, 28745, 12000, 13500, -1.5, 410.0), -- Assault GBH
(@FY2324, 1, 8, NULL, 9412, 3800, 4200, -5.1, 134.2),  -- Rape
(@FY2324, 1, 12, NULL, 15834, 5200, 5800, 1.2, 225.8), -- Burglary Residential
(@FY2324, 1, 14, NULL, 4211, 1200, 1500, -3.5, 60.1),  -- Theft of Motor Vehicle

-- Free State
(@FY2324, 2, 1, NULL, 1422, 680, 750, -6.1, 48.4),
(@FY2324, 2, 2, NULL, 1834, 800, 900, -4.3, 62.4),
(@FY2324, 2, 3, NULL, 10234, 4500, 5100, -2.1, 348.5),
(@FY2324, 2, 8, NULL, 3187, 1400, 1600, -7.2, 108.5),
(@FY2324, 2, 12, NULL, 8234, 3200, 3600, 0.8, 280.4),
(@FY2324, 2, 14, NULL, 2134, 700, 850, -5.2, 72.7),

-- Gauteng
(@FY2324, 3, 1, NULL, 5892, 2650, 3100, -8.5, 36.0),
(@FY2324, 3, 2, NULL, 7634, 3400, 3900, -6.2, 46.6),
(@FY2324, 3, 3, NULL, 42345, 18500, 21000, -3.8, 258.6),
(@FY2324, 3, 8, NULL, 12456, 5200, 6000, -4.1, 76.1),
(@FY2324, 3, 12, NULL, 35678, 14200, 16000, 2.4, 218.0),
(@FY2324, 3, 14, NULL, 18934, 6200, 7200, -4.8, 115.6),

-- KwaZulu-Natal
(@FY2324, 4, 1, NULL, 6878, 3100, 3600, -5.2, 56.5),
(@FY2324, 4, 2, NULL, 7234, 3200, 3700, -3.8, 59.4),
(@FY2324, 4, 3, NULL, 38234, 16800, 19000, -2.5, 314.0),
(@FY2324, 4, 8, NULL, 13456, 5600, 6400, -3.5, 110.5),
(@FY2324, 4, 12, NULL, 26834, 10800, 12200, 1.8, 220.3),
(@FY2324, 4, 14, NULL, 11234, 3800, 4400, -4.2, 92.2),

-- Limpopo
(@FY2324, 5, 1, NULL, 1234, 560, 650, -9.8, 20.0),
(@FY2324, 5, 2, NULL, 1567, 700, 800, -7.2, 25.4),
(@FY2324, 5, 3, NULL, 8234, 3600, 4100, -3.5, 133.3),
(@FY2324, 5, 8, NULL, 3456, 1500, 1700, -6.8, 56.0),
(@FY2324, 5, 12, NULL, 7234, 2800, 3200, 0.5, 117.2),
(@FY2324, 5, 14, NULL, 2134, 700, 850, -5.5, 34.6),

-- Mpumalanga
(@FY2324, 6, 1, NULL, 1567, 710, 820, -7.5, 31.9),
(@FY2324, 6, 2, NULL, 1834, 820, 940, -5.8, 37.3),
(@FY2324, 6, 3, NULL, 9234, 4100, 4600, -2.2, 188.0),
(@FY2324, 6, 8, NULL, 3789, 1600, 1850, -5.2, 77.2),
(@FY2324, 6, 12, NULL, 8234, 3200, 3600, 1.2, 167.7),
(@FY2324, 6, 14, NULL, 2234, 750, 890, -4.8, 45.5),

-- North West
(@FY2324, 7, 1, NULL, 1834, 830, 960, -6.8, 43.3),
(@FY2324, 7, 2, NULL, 2134, 960, 1100, -5.2, 50.4),
(@FY2324, 7, 3, NULL, 11234, 4900, 5600, -2.8, 265.4),
(@FY2324, 7, 8, NULL, 4234, 1800, 2100, -6.5, 100.0),
(@FY2324, 7, 12, NULL, 9234, 3600, 4100, 0.9, 218.1),
(@FY2324, 7, 14, NULL, 2567, 850, 1000, -5.8, 60.6),

-- Northern Cape
(@FY2324, 8, 1, NULL, 567, 260, 300, 3.2, 43.6),
(@FY2324, 8, 2, NULL, 678, 310, 360, 1.8, 52.1),
(@FY2324, 8, 3, NULL, 3456, 1500, 1700, -0.5, 265.6),
(@FY2324, 8, 8, NULL, 1234, 520, 600, -2.8, 94.8),
(@FY2324, 8, 12, NULL, 3456, 1300, 1500, 2.1, 265.6),
(@FY2324, 8, 14, NULL, 567, 180, 220, -3.2, 43.6),

-- Western Cape
(@FY2324, 9, 1, NULL, 4534, 2050, 2400, -10.2, 61.1),
(@FY2324, 9, 2, NULL, 5234, 2350, 2750, -8.5, 70.5),
(@FY2324, 9, 3, NULL, 32345, 14200, 16000, -4.2, 435.8),
(@FY2324, 9, 8, NULL, 8234, 3400, 3900, -7.8, 110.9),
(@FY2324, 9, 12, NULL, 21345, 8500, 9600, 1.5, 287.6),
(@FY2324, 9, 14, NULL, 10234, 3400, 4000, -6.2, 137.9);
GO

-- ----------------------------------------------------------
-- Q4 2024/25 (Jan-Mar 2025) Stats
-- ----------------------------------------------------------
INSERT INTO FACT_CRIME_STATS (DateKey, ProvinceID, CrimeTypeID, StationID, ReportedCases, CasesSolved, ArrestsMade, YoY_Change, CasesPer100K)
VALUES
(@FY2425, 3, 1, NULL, 1389, 620, 720, -9.8, 8.5),   -- Gauteng Murder Q4
(@FY2425, 4, 1, NULL, 1632, 735, 855, -8.3, 13.4),   -- KZN Murder Q4
(@FY2425, 9, 1, NULL, 1084, 490, 575, -10.5, 14.6),  -- WC Murder Q4
(@FY2425, 1, 1, NULL, 968, 442, 504, -6.1, 13.8),    -- EC Murder Q4
(@FY2425, 3, 8, NULL, 3187, 1328, 1536, -3.3, 19.5), -- Gauteng Rape Q4
(@FY2425, 4, 8, NULL, 3312, 1377, 1576, -4.1, 27.2), -- KZN Rape Q4
(@FY2425, 3, 19, NULL, 12074, 4200, 5100, 4.7, 73.7); -- Commercial Crime Gauteng
GO

-- ----------------------------------------------------------
-- Station-Level Data (Top High-Crime Stations)
-- ----------------------------------------------------------
INSERT INTO FACT_CRIME_STATS (DateKey, ProvinceID, CrimeTypeID, StationID, ReportedCases, CasesSolved, ArrestsMade, YoY_Change)
VALUES
-- Nyanga, WC (highest murder station)
(@FY2324, 9, 1, 1, 289, 102, 128, -12.5),
(@FY2324, 9, 8, 1, 234, 89, 105, -8.2),
(@FY2324, 9, 3, 1, 1567, 620, 720, -5.4),

-- Khayelitsha, WC
(@FY2324, 9, 1, 2, 267, 95, 118, -10.8),
(@FY2324, 9, 8, 2, 198, 76, 89, -7.5),
(@FY2324, 9, 3, 2, 1423, 568, 658, -4.2),

-- Johannesburg Central, GP
(@FY2324, 3, 1, 6, 198, 72, 89, -8.5),
(@FY2324, 3, 19, 6, 2345, 890, 1050, 5.2),
(@FY2324, 3, 14, 6, 1234, 420, 510, -4.8),

-- Hillbrow, GP
(@FY2324, 3, 1, 7, 156, 58, 72, -9.2),
(@FY2324, 3, 8, 7, 178, 68, 82, -6.8),
(@FY2324, 3, 19, 7, 1567, 590, 710, 4.8),

-- Durban Central, KZN
(@FY2324, 4, 1, 11, 134, 51, 63, -7.8),
(@FY2324, 4, 8, 11, 187, 71, 85, -5.5),
(@FY2324, 4, 12, 11, 1567, 620, 720, 2.1),

-- Umlazi, KZN
(@FY2324, 4, 1, 12, 178, 66, 82, -8.2),
(@FY2324, 4, 8, 12, 234, 88, 105, -6.2),
(@FY2324, 4, 3, 12, 1234, 490, 580, -3.8);
GO

-- ----------------------------------------------------------
-- GBV Fact Data 2024/25 Q1
-- ----------------------------------------------------------
DELETE FROM FACT_GBV_STATS;
GO

INSERT INTO FACT_GBV_STATS (DateKey, ProvinceID, VictimGender, VictimAgeGroup, CrimeTypeID, CasesReported, Convictions)
VALUES
-- Women Murder Q1 2024/25
(20240630, 3, 'F', 'Adult', 1,  189, 42),
(20240630, 4, 'F', 'Adult', 1,  198, 38),
(20240630, 9, 'F', 'Adult', 1,  134, 31),
(20240630, 1, 'F', 'Adult', 1,   98, 22),
-- Women Attempted Murder Q1
(20240630, 3, 'F', 'Adult', 2,  312, 55),
(20240630, 4, 'F', 'Adult', 2,  287, 48),
-- Women Assault GBH Q1
(20240630, 3, 'F', 'Adult', 3, 2345, 312),
(20240630, 4, 'F', 'Adult', 3, 2134, 287),
-- Children Murder Q1 2024/25
(20240630, 3, 'F', 'Child', 1,   78, 12),
(20240630, 4, 'F', 'Child', 1,   67, 10),
(20240630, 3, 'M', 'Child', 1,   89, 15),
(20240630, 4, 'M', 'Child', 1,   72, 11);
GO

-- ----------------------------------------------------------
-- Operation Shanela Stats
-- ----------------------------------------------------------
DELETE FROM FACT_OPERATION_STATS;
GO

INSERT INTO FACT_OPERATION_STATS (DateKey, ProvinceID, OperationName, ArrestsTotal, FirearmsSeized, DrugsSeized_KG, VehiclesRecovered)
VALUES
(20240331, 3, 'Operation Shanela',  156789, 4123, 2345.50, 5678),
(20240331, 4, 'Operation Shanela',  134567, 3890, 1987.30, 4890),
(20240331, 9, 'Operation Shanela',  145678, 3567, 2134.80, 5234),
(20240331, 1, 'Operation Shanela',   98765, 2345, 1567.20, 3456),
(20240331, 2, 'Operation Shanela',   45678, 1234,  876.50, 1876),
(20240630, 3, 'Operation Shanela',   42345, 1123,  789.20, 1678),
(20240630, 4, 'Operation Shanela',   38976,  987,  678.40, 1456),
(20240630, 9, 'Operation Shanela',   41234, 1056,  734.80, 1567);
GO

PRINT 'Fact data inserted successfully.';
GO