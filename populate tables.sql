USE StarSchemaTaxiDB;
GO

-- 1. DimVendor
INSERT INTO DimVendor (VendorID, VendorName)
VALUES 
    (1, 'Creative Mobile Technologies, LLC'),
    (2, 'VeriFone Inc.');

-- 2. DimRateCode
INSERT INTO DimRateCode (RateCodeID, RateCodeDescription)
VALUES 
    (1, 'Standard rate'),
    (2, 'JFK'),
    (3, 'Newark'),
    (4, 'Nassau or Westchester'),
    (5, 'Negotiated fare'),
    (6, 'Group ride');

-- 3. DimPaymentType
INSERT INTO DimPaymentType (PaymentTypeID, PaymentTypeDescription)
VALUES 
    (1, 'Credit card'),
    (2, 'Cash'),
    (3, 'No charge'),
    (4, 'Dispute'),
    (5, 'Unknown'),
    (6, 'Voided trip');

-- 4. DimLocation (Loads directly from the imported CSV table)
INSERT INTO DimLocation (LocationID, Borough, Zone, ServiceZone)
SELECT 
    LocationID, 
    Borough, 
    Zone, 
    service_zone 
FROM dbo.stg_ZoneLookup;

-- 5. DimDate
INSERT INTO DimDate (DateSK, FullDate, [Year], [Quarter], [Month], [MonthName], [DayOfWeek], [IsWeekend])
SELECT DISTINCT
    CAST(FORMAT(TripDate, 'yyyyMMdd') AS INT) AS DateSK,
    TripDate,
    YEAR(TripDate),
    DATEPART(QUARTER, TripDate),
    MONTH(TripDate),
    DATENAME(MONTH, TripDate),
    DATENAME(WEEKDAY, TripDate),
    CASE 
        WHEN DATENAME(WEEKDAY, TripDate) IN ('Saturday', 'Sunday') THEN 1 
        ELSE 0 
    END
FROM (
    SELECT CAST(pickup_datetime AS DATE) AS TripDate FROM dbo.stg_TaxiData WHERE pickup_datetime IS NOT NULL
    UNION
    SELECT CAST(dropoff_datetime AS DATE) AS TripDate FROM dbo.stg_TaxiData WHERE dropoff_datetime IS NOT NULL
) AS AllDates;

-- 6. FactTaxiTrips
INSERT INTO FactTaxiTrips (
    VendorSK, RateCodeSK, PaymentTypeSK, PickupLocationSK, DropoffLocationSK,
    PickupDateSK, DropoffDateSK, PickupHour, DropoffHour, StoreAndFwdFlag,
    PassengerCount, TripDistance, TripDurationSeconds,
    FareAmount, Extra, MtaTax, TipAmount, TollsAmount, ImprovementSurcharge, TotalAmount, SpeedMph
)
SELECT 
    v.VendorSK,
    rc.RateCodeSK,
    pt.PaymentTypeSK,
    pl.LocationSK,
    dl.LocationSK,
    CAST(FORMAT(s.pickup_datetime, 'yyyyMMdd') AS INT),
    CAST(FORMAT(s.dropoff_datetime, 'yyyyMMdd') AS INT),
    DATEPART(HOUR, s.pickup_datetime),
    DATEPART(HOUR, s.dropoff_datetime),
    s.store_and_fwd_flag,
    s.passenger_count,
    s.trip_distance,
    s.trip_duration_seconds,
    s.fare_amount,
    s.extra,
    s.mta_tax,
    s.tip_amount,
    s.tolls_amount,
    s.imp_surcharge,
    s.total_amount,
    s.speed_mph
FROM dbo.stg_TaxiData s
LEFT JOIN DimVendor v ON s.vendor_id = v.VendorID
LEFT JOIN DimRateCode rc ON s.rate_code = rc.RateCodeID
LEFT JOIN DimPaymentType pt ON s.payment_type = pt.PaymentTypeID
LEFT JOIN DimLocation pl ON s.pickup_location_id = pl.LocationID
LEFT JOIN DimLocation dl ON s.dropoff_location_id = dl.LocationID;
GO