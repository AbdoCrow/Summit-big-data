USE StarSchemaTaxiDB;
GO

-- 1. Drop existing tables in dependency order (Fact first, then Dimensions)
DROP TABLE IF EXISTS dbo.FactTaxiTrips;
DROP TABLE IF EXISTS dbo.DimVendor;
DROP TABLE IF EXISTS dbo.DimRateCode;
DROP TABLE IF EXISTS dbo.DimPaymentType;
DROP TABLE IF EXISTS dbo.DimLocation;
DROP TABLE IF EXISTS dbo.DimDate;
GO

-- 2. Create Dimension Tables
CREATE TABLE DimVendor (
    VendorSK INT IDENTITY(1,1) PRIMARY KEY,
    VendorID INT UNIQUE NOT NULL,
    VendorName VARCHAR(100) NOT NULL
);

CREATE TABLE DimRateCode (
    RateCodeSK INT IDENTITY(1,1) PRIMARY KEY,
    RateCodeID INT UNIQUE NOT NULL,
    RateCodeDescription VARCHAR(100) NOT NULL
);

CREATE TABLE DimPaymentType (
    PaymentTypeSK INT IDENTITY(1,1) PRIMARY KEY,
    PaymentTypeID INT UNIQUE NOT NULL,
    PaymentTypeDescription VARCHAR(100) NOT NULL
);

CREATE TABLE DimLocation (
    LocationSK INT IDENTITY(1,1) PRIMARY KEY,
    LocationID INT UNIQUE NOT NULL,
    Borough VARCHAR(50) NOT NULL,
    Zone VARCHAR(100) NOT NULL,
    ServiceZone VARCHAR(50) NOT NULL
);

CREATE TABLE DimDate (
    DateSK INT PRIMARY KEY, -- Format: YYYYMMDD
    FullDate DATE NOT NULL,
    [Year] INT NOT NULL,
    [Quarter] INT NOT NULL,
    [Month] INT NOT NULL,
    [MonthName] VARCHAR(20) NOT NULL,
    [DayOfWeek] VARCHAR(20) NOT NULL,
    [IsWeekend] BIT NOT NULL
);
GO

-- 3. Create Fact Table
CREATE TABLE FactTaxiTrips (
    TripSK BIGINT IDENTITY(1,1) PRIMARY KEY,
    VendorSK INT FOREIGN KEY REFERENCES DimVendor(VendorSK),
    RateCodeSK INT FOREIGN KEY REFERENCES DimRateCode(RateCodeSK),
    PaymentTypeSK INT FOREIGN KEY REFERENCES DimPaymentType(PaymentTypeSK),
    PickupLocationSK INT FOREIGN KEY REFERENCES DimLocation(LocationSK),
    DropoffLocationSK INT FOREIGN KEY REFERENCES DimLocation(LocationSK),
    PickupDateSK INT FOREIGN KEY REFERENCES DimDate(DateSK),
    DropoffDateSK INT FOREIGN KEY REFERENCES DimDate(DateSK),
    PickupHour TINYINT,
    DropoffHour TINYINT,
    StoreAndFwdFlag CHAR(1),
    PassengerCount INT,
    TripDistance DECIMAL(9,2),
    TripDurationSeconds INT,
    FareAmount DECIMAL(9,2),
    Extra DECIMAL(9,2),
    MtaTax DECIMAL(9,2),
    TipAmount DECIMAL(9,2),
    TollsAmount DECIMAL(9,2),
    ImprovementSurcharge DECIMAL(9,2),
    TotalAmount DECIMAL(9,2),
    SpeedMph DECIMAL(9,2)
);
GO