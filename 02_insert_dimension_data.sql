-- ============================================================
-- SAPS Crime Stats - Dimension Data Population
-- ============================================================
USE SAPS_CrimeStats;
GO

-- ----------------------------------------------------------
-- Insert Provinces
-- ----------------------------------------------------------
INSERT INTO DIM_PROVINCE (ProvinceCode, ProvinceName, Region, Population2024, AreaKM2)
VALUES
('EC', 'Eastern Cape',   'Coastal',  7011000,  168966.00),
('FS', 'Free State',     'Inland',   2937000,  129825.00),
('GP', 'Gauteng',        'Inland',   16372000, 18178.00),
('KZ', 'KwaZulu-Natal',  'Coastal',  12182000, 94361.00),
('LP', 'Limpopo',        'Inland',   6176000,  125755.00),
('MP', 'Mpumalanga',     'Inland',   4911000,  76495.00),
('NW', 'North West',     'Inland',   4233000,  104882.00),
('NC', 'Northern Cape',  'Inland',   1301000,  372889.00),
('WC', 'Western Cape',   'Coastal',  7422000,  129462.00);
GO

-- ----------------------------------------------------------
-- Insert Crime Types
-- ----------------------------------------------------------
INSERT INTO DIM_CRIME_TYPE (CrimeCategory, CrimeSubType, SeverityLevel, IsViolent, IsProperty, IsGBVRelated)
VALUES
('Contact Crime',      'Murder',                          5, 1, 0, 0),
('Contact Crime',      'Attempted Murder',                5, 1, 0, 0),
('Contact Crime',      'Assault GBH',                     4, 1, 0, 0),
('Contact Crime',      'Common Assault',                  3, 1, 0, 0),
('Contact Crime',      'Common Robbery',                  3, 1, 0, 0),
('Contact Crime',      'Robbery Aggravated',              4, 1, 0, 0),
('Contact Crime',      'Sexual Offences',                 5, 1, 0, 1),
('Contact Crime',      'Rape',                            5, 1, 0, 1),
('Contact Crime',      'Kidnapping',                      5, 1, 0, 0),
('Contact-Related',    'Arson',                           3, 0, 1, 0),
('Contact-Related',    'Malicious Damage to Property',    2, 0, 1, 0),
('Property Crime',     'Burglary Residential',            3, 0, 1, 0),
('Property Crime',     'Burglary Non-Residential',        3, 0, 1, 0),
('Property Crime',     'Theft of Motor Vehicle',          3, 0, 1, 0),
('Property Crime',     'Theft out of Motor Vehicle',      2, 0, 1, 0),
('Property Crime',     'Stock Theft',                     2, 0, 1, 0),
('Property Crime',     'Shoplifting',                     2, 0, 1, 0),
('Other Serious',      'Commercial Crime',                3, 0, 0, 0),
('Other Serious',      'Drug-Related Crime',              3, 0, 0, 0),
('Other Serious',      'Illegal Possession of Firearms',  4, 0, 0, 0),
('Other Serious',      'Driving Under Influence',         2, 0, 0, 0),
('Aggravated Robbery', 'Carjacking',                      5, 1, 1, 0),
('Aggravated Robbery', 'Truck Hijacking',                 5, 1, 1, 0),
('Aggravated Robbery', 'Robbery at Residential Premises', 4, 1, 1, 0),
('Aggravated Robbery', 'Robbery at Business Premises',    4, 1, 1, 0),
('Aggravated Robbery', 'Cash-in-Transit Heist',           5, 1, 1, 0);
GO

-- ----------------------------------------------------------
-- Insert Date Dimension (2020 to 2026)
-- ----------------------------------------------------------
DECLARE @StartDate DATE = '2020-04-01';
DECLARE @EndDate   DATE = '2026-03-31';
DECLARE @CurrDate  DATE = @StartDate;

WHILE @CurrDate <= @EndDate
BEGIN
    INSERT INTO DIM_DATE (
        DateKey, FullDate, CalendarYear, FinancialYear, Quarter, QuarterName,
        MonthNumber, MonthName, MonthShort, DayOfMonth, DayOfWeek, DayName,
        IsWeekend, IsHoliday
    )
    VALUES (
        CAST(FORMAT(@CurrDate, 'yyyyMMdd') AS INT),
        @CurrDate,
        YEAR(@CurrDate),
        CASE WHEN MONTH(@CurrDate) >= 4 
             THEN CAST(YEAR(@CurrDate) AS VARCHAR) + '/' + CAST(YEAR(@CurrDate)+1 AS VARCHAR)
             ELSE CAST(YEAR(@CurrDate)-1 AS VARCHAR) + '/' + CAST(YEAR(@CurrDate) AS VARCHAR)
        END,
        CASE 
            WHEN MONTH(@CurrDate) IN (4,5,6) THEN 1
            WHEN MONTH(@CurrDate) IN (7,8,9) THEN 2
            WHEN MONTH(@CurrDate) IN (10,11,12) THEN 3
            ELSE 4 
        END,
        'Q' + CAST(CASE 
            WHEN MONTH(@CurrDate) IN (4,5,6) THEN 1
            WHEN MONTH(@CurrDate) IN (7,8,9) THEN 2
            WHEN MONTH(@CurrDate) IN (10,11,12) THEN 3
            ELSE 4 
        END AS VARCHAR),
        MONTH(@CurrDate),
        DATENAME(MONTH, @CurrDate),
        FORMAT(@CurrDate, 'MMM'),
        DAY(@CurrDate),
        DATEPART(WEEKDAY, @CurrDate),
        DATENAME(WEEKDAY, @CurrDate),
        CASE WHEN DATEPART(WEEKDAY, @CurrDate) IN (1,7) THEN 1 ELSE 0 END,
        0
    );
    SET @CurrDate = DATEADD(DAY, 1, @CurrDate);
END
GO

-- ----------------------------------------------------------
-- Insert Sample Police Stations (Top stations by crime)
-- ----------------------------------------------------------
INSERT INTO DIM_POLICE_STATION (StationCode, StationName, ProvinceID, DistrictName, Municipality, Latitude, Longitude, IsHighCrime, IsPresidential)
VALUES
('SAPS001', 'Nyanga',              9, 'Cape Metro',    'City of Cape Town',     -33.988, 18.584, 1, 1),
('SAPS002', 'Khayelitsha',         9, 'Cape Metro',    'City of Cape Town',     -34.033, 18.682, 1, 1),
('SAPS003', 'Mitchells Plain',     9, 'Cape Metro',    'City of Cape Town',     -34.056, 18.609, 1, 1),
('SAPS004', 'Gugulethu',           9, 'Cape Metro',    'City of Cape Town',     -33.965, 18.570, 1, 0),
('SAPS005', 'Philippi East',       9, 'Cape Metro',    'City of Cape Town',     -34.030, 18.660, 1, 0),
('SAPS006', 'Johannesburg Central',2, 'Johannesburg',  'City of Johannesburg',  -26.204, 28.047, 1, 1),
('SAPS007', 'Hillbrow',            2, 'Johannesburg',  'City of Johannesburg',  -26.188, 28.049, 1, 1),
('SAPS008', 'Pretoria Central',    2, 'Tshwane',       'City of Tshwane',       -25.747, 28.188, 1, 0),
('SAPS009', 'Alexandra',           2, 'Johannesburg',  'City of Johannesburg',  -26.104, 28.097, 1, 0),
('SAPS010', 'Tembisa',             2, 'Ekurhuleni',    'Ekurhuleni',            -26.006, 28.233, 1, 0),
('SAPS011', 'Durban Central',      4, 'eThekwini',     'eThekwini Metro',       -29.858, 31.025, 1, 1),
('SAPS012', 'Umlazi',              4, 'eThekwini',     'eThekwini Metro',       -29.970, 30.883, 1, 1),
('SAPS013', 'Pinetown',            4, 'eThekwini',     'eThekwini Metro',       -29.818, 30.853, 1, 0),
('SAPS014', 'Newcastle',           4, 'Amajuba',       'Newcastle',             -27.757, 29.984, 1, 0),
('SAPS015', 'KwaMashu',            4, 'eThekwini',     'eThekwini Metro',       -29.739, 30.981, 1, 0),
('SAPS016', 'Gqeberha Central',    1, 'Nelson Mandela','Gqeberha',              -33.961, 25.620, 1, 0),
('SAPS017', 'Mthatha',             1, 'OR Tambo',      'Mthatha',               -31.588, 28.784, 1, 0),
('SAPS018', 'Rustenburg',          7, 'Bojanala',      'Rustenburg',            -25.666, 27.242, 1, 0),
('SAPS019', 'Polokwane',           5, 'Capricorn',     'Polokwane',             -23.896, 29.449, 0, 0),
('SAPS020', 'Kimberley',           8, 'Frances Baard', 'Sol Plaatje',           -28.728, 24.749, 0, 0),
('SAPS021', 'Bloemfontein',        3, 'Mangaung',      'Mangaung',              -29.085, 26.159, 0, 0),
('SAPS022', 'Mbombela',            6, 'Ehlanzeni',     'Mbombela',              -25.475, 30.969, 0, 0);
GO

PRINT 'Dimension data inserted successfully.';
GO